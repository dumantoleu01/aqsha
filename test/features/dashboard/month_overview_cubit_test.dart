import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/budgets/data/budgets_repository_impl.dart';
import 'package:aqsha/features/dashboard/data/analytics_repository_impl.dart';
import 'package:aqsha/features/dashboard/domain/month_overview.dart';
import 'package:aqsha/features/dashboard/domain/today_allowance.dart';
import 'package:aqsha/features/dashboard/presentation/cubit/month_overview_cubit.dart';
import 'package:aqsha/features/dashboard/presentation/cubit/month_overview_state.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late TransactionsRepositoryImpl tx;
  late int accountId;
  late int food;
  final DateTime today = DateTime(2026, 12, 4, 14, 32);

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    tx = TransactionsRepositoryImpl(db);
    accountId = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card),
        );
    final List<CategoryRow> cats = await db.select(db.categories).get();
    food = cats.firstWhere((CategoryRow c) => c.nameRu == 'Продукты').id;
  });
  tearDown(() => db.close());

  Future<void> spend(DateTime date, int amountMinor) => tx.createTransaction(
    accountId: accountId,
    categoryId: food,
    amountMinor: amountMinor,
    type: EntryType.expense,
    date: date,
  );

  MonthOverviewCubit cubit() => MonthOverviewCubit(
    AnalyticsRepositoryImpl(db),
    BudgetsRepositoryImpl(db),
    clock: () => today,
  );

  Matcher loaded({
    required int spent,
    required int? paceTarget,
    required AllowanceSource source,
  }) => isA<MonthOverviewLoaded>().having(
    (MonthOverviewLoaded s) => (
      s.overview.spentMinor,
      s.overview.pace.targetMinor,
      s.overview.allowance.source,
    ),
    'траты, цель темпа, база «можно сегодня»',
    (spent, paceTarget, source),
  );

  test('сводка текущего месяца: траты, прошлый месяц, бюджеты', () async {
    await spend(DateTime(2026, 12, 1, 10), 400000);
    await spend(DateTime(2026, 11, 20), 3100000); // прошлый месяц
    await spend(DateTime(2027, 1, 2), 999); // следующий — не в счёт

    final MonthOverviewCubit c = cubit();
    await expectLater(
      c.stream,
      emitsThrough(
        loaded(
          spent: 400000,
          paceTarget: 3100000,
          source: AllowanceSource.none,
        ),
      ),
    );
    final MonthOverview o = (c.state as MonthOverviewLoaded).overview;
    expect(o.today, today);
    expect(o.daily.byDayMinor.first, 400000);
    await c.close();
  });

  test('новая трата и бюджет пересчитывают сводку', () async {
    final MonthOverviewCubit c = cubit();
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        loaded(spent: 0, paceTarget: null, source: AllowanceSource.none),
        loaded(spent: 150000, paceTarget: null, source: AllowanceSource.none),
        loaded(
          spent: 150000,
          paceTarget: 6200000,
          source: AllowanceSource.budgets,
        ),
      ]),
    );
    await c.stream.first;
    await spend(DateTime(2026, 12, 4, 9), 150000);
    await c.stream.first;
    await BudgetsRepositoryImpl(db).createBudget(
      categoryId: food,
      period: BudgetPeriod.month,
      limitMinor: 6200000,
    );
    await states;
    await c.close();
  });

  test('общий бюджет месяца главнее суммы бюджетов категорий', () async {
    final BudgetsRepositoryImpl budgets = BudgetsRepositoryImpl(db);
    await budgets.createBudget(
      categoryId: food,
      period: BudgetPeriod.month,
      limitMinor: 6200000,
    );
    await budgets.saveOverallBudget(limitMinor: 30000000);

    final MonthOverviewCubit c = cubit();
    await expectLater(
      c.stream,
      emitsThrough(
        loaded(spent: 0, paceTarget: 30000000, source: AllowanceSource.budgets),
      ),
    );
    final MonthOverview o = (c.state as MonthOverviewLoaded).overview;
    expect(o.allowance.dailyMinor, 30000000 ~/ 28);
    await c.close();
  });

  test('перевод не меняет траты, остаток и «можно сегодня»', () async {
    final int cash = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Наличные', type: AccountType.cash),
        );
    await spend(DateTime(2026, 12, 2, 10), 400000);
    await tx.createTransaction(
      accountId: accountId,
      transferAccountId: cash,
      amountMinor: 5000000,
      type: EntryType.transfer,
      date: DateTime(2026, 12, 3, 12),
    );

    final MonthOverviewCubit c = cubit();
    await expectLater(
      c.stream,
      emitsThrough(
        loaded(spent: 400000, paceTarget: null, source: AllowanceSource.none),
      ),
    );
    final MonthOverview o = (c.state as MonthOverviewLoaded).overview;
    expect(o.daily.byDayMinor.take(4), <int>[0, 400000, 0, 0]);
    expect(o.left.incomeMinor, 0);
    await c.close();
  });

  test('трата задним числом — в своём дне месяца и в темпе', () async {
    // Сегодня 4 декабря; трату 1 декабря записали только сейчас.
    await spend(DateTime(2026, 12, 1, 18), 250000);

    final MonthOverviewCubit c = cubit();
    await expectLater(
      c.stream,
      emitsThrough(
        loaded(spent: 250000, paceTarget: null, source: AllowanceSource.none),
      ),
    );
    final MonthOverview o = (c.state as MonthOverviewLoaded).overview;
    expect(o.daily.byDayMinor.take(4), <int>[250000, 0, 0, 0]);
    expect(o.pace.cumulativeMinor, <int>[0, 250000, 250000, 250000, 250000]);
    await c.close();
  });
}
