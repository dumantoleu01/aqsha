import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/dashboard/domain/category_spending.dart';
import 'package:aqsha/features/reports/domain/period_range.dart';
import 'package:aqsha/features/reports/presentation/cubit/charts_cubit.dart';
import 'package:aqsha/features/reports/presentation/cubit/charts_state.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late TransactionsRepositoryImpl tx;
  late int gold;
  late int food;
  late int taxi;
  late int salary;
  final DateTime today = DateTime(2026, 12, 17, 14, 32);

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    tx = TransactionsRepositoryImpl(db);
    gold = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card),
        );
    final List<CategoryRow> cats = await db.select(db.categories).get();
    int cat(String ru) => cats.firstWhere((CategoryRow c) => c.nameRu == ru).id;
    food = cat('Продукты');
    taxi = cat('Транспорт');
    salary = cat('Зарплата');
  });
  tearDown(() => db.close());

  Future<void> add(
    DateTime date,
    int tenge, {
    int? category,
    EntryType type = EntryType.expense,
  }) => tx.createTransaction(
    accountId: gold,
    categoryId: category,
    amountMinor: tenge * 100,
    type: type,
    date: date,
  );

  ChartsCubit cubit() => ChartsCubit(tx, clock: () => today);

  Matcher report({
    required EntryType kind,
    required PeriodRange selected,
    required int total,
  }) => isA<ChartsState>()
      .having((ChartsState s) => s.kind, 'вид', kind)
      .having((ChartsState s) => s.selected, 'период', selected)
      .having((ChartsState s) => s.report?.totalMinor, 'итого', total);

  Matcher loading(PeriodRange selected) => isA<ChartsState>()
      .having((ChartsState s) => s.selected, 'период', selected)
      .having((ChartsState s) => s.report, 'отчёт', isNull);

  final PeriodRange dec = PeriodRange.of(PeriodType.month, today);

  test('сначала — расходы этого месяца: структура, ряд и сравнение', () async {
    await add(DateTime(2026, 12, 3), 6000, category: food);
    await add(DateTime(2026, 12, 5), 2000, category: taxi);
    await add(DateTime(2026, 11, 5), 4000, category: food);
    await add(
      DateTime(2026, 12, 1),
      450000,
      category: salary,
      type: EntryType.income,
    );

    final ChartsCubit c = cubit();
    expect(c.state.selected, dec);
    expect(c.state.report, isNull);
    await expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        report(kind: EntryType.expense, selected: dec, total: 800000),
      ]),
    );
    final ChartsState s = c.state;
    expect(
      s.report!.breakdown.categories.map((CategorySpending x) => x.categoryId),
      <int?>[food, taxi],
    );
    expect(s.report!.series.points.last.totalMinor, 800000);
    expect(s.report!.comparison.previousMinor, 400000);
    expect(s.strip, hasLength(12));
    expect(s.strip.last, dec);
    await c.close();
  });

  test('доходы ↔ расходы — без нового запроса', () async {
    await add(
      DateTime(2026, 12, 1),
      450000,
      category: salary,
      type: EntryType.income,
    );
    final ChartsCubit c = cubit();
    await c.stream.first;
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        report(kind: EntryType.income, selected: dec, total: 45000000),
      ]),
    );
    c.setKind(EntryType.income);
    await states;
    await c.close();
  });

  test('прошлый период из полосы и тип «Неделя»', () async {
    await add(DateTime(2026, 11, 20), 3000, category: food);
    await add(DateTime(2026, 12, 15), 700, category: taxi);
    final ChartsCubit c = cubit();
    await c.stream.first;
    final PeriodRange week = PeriodRange.of(PeriodType.week, today);
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        loading(dec.previous),
        report(kind: EntryType.expense, selected: dec.previous, total: 300000),
        loading(week),
        report(kind: EntryType.expense, selected: week, total: 70000),
      ]),
    );
    c.select(dec.previous);
    await c.stream.firstWhere((ChartsState s) => s.report != null);
    c.setPeriodType(PeriodType.week);
    await states;
    expect(c.state.strip.last, week);
    await c.close();
  });

  test('будущий период не выбирается', () async {
    final ChartsCubit c = cubit();
    await c.stream.first;
    c.select(dec.next);
    expect(c.state.selected, dec);
    await c.close();
  });

  test('свой период: выбранные дни, полоса — только он', () async {
    await add(DateTime(2026, 12, 10), 500, category: food);
    await add(DateTime(2026, 12, 12), 900, category: food);
    final ChartsCubit c = cubit();
    await c.stream.first;
    final PeriodRange custom = PeriodRange.custom(
      DateTime(2026, 12, 9),
      DateTime(2026, 12, 11),
    );
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        loading(custom),
        report(kind: EntryType.expense, selected: custom, total: 50000),
      ]),
    );
    c.setCustomRange(DateTime(2026, 12, 9), DateTime(2026, 12, 11));
    await states;
    expect(c.state.periodType, PeriodType.custom);
    expect(c.state.strip, <PeriodRange>[custom]);
    await c.close();
  });

  test('новая запись пересчитывает отчёт вживую', () async {
    final ChartsCubit c = cubit();
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        report(kind: EntryType.expense, selected: dec, total: 0),
        report(kind: EntryType.expense, selected: dec, total: 125000),
      ]),
    );
    await c.stream.first;
    await add(DateTime(2026, 12, 17, 9), 1250, category: food);
    await states;
    await c.close();
  });
}
