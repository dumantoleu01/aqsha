import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/reports/presentation/cubit/year_stats_cubit.dart';
import 'package:aqsha/features/reports/presentation/cubit/year_stats_state.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late TransactionsRepositoryImpl tx;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    tx = TransactionsRepositoryImpl(db);
    final int gold = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card),
        );
    Future<void> add(DateTime date, int tenge, EntryType type) =>
        tx.createTransaction(
          accountId: gold,
          amountMinor: tenge * 100,
          type: type,
          date: date,
        );
    await add(DateTime(2026, 12, 3), 186400, EntryType.expense);
    await add(DateTime(2026, 12, 1), 450000, EntryType.income);
    await add(DateTime(2025, 6, 9), 1000, EntryType.expense);
  });
  tearDown(() => db.close());

  YearStatsCubit cubit() =>
      YearStatsCubit(tx, clock: () => DateTime(2026, 12, 17, 14));

  Matcher year(int y, {int? expense}) => isA<YearStatsState>()
      .having((YearStatsState s) => s.year, 'год', y)
      .having(
        (YearStatsState s) => s.stats?.expenseMinor,
        'расходы года',
        expense,
      );

  test('открывается на текущем годе с итогом', () async {
    final YearStatsCubit c = cubit();
    expect(c.state.year, 2026);
    await expectLater(
      c.stream,
      emitsInOrder(<Matcher>[year(2026, expense: 18640000)]),
    );
    expect(c.state.stats!.incomeMinor, 45000000);
    expect(c.state.stats!.months, hasLength(12));
    await c.close();
  });

  test('листает назад; вперёд дальше текущего — нельзя', () async {
    final YearStatsCubit c = cubit();
    await c.stream.first;
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        year(2025),
        year(2025, expense: 100000),
        year(2026),
        year(2026, expense: 18640000),
      ]),
    );
    c.nextYear(); // уже текущий — ничего
    c.previousYear();
    await c.stream.firstWhere((YearStatsState s) => s.stats != null);
    c.nextYear();
    await states;
    await c.close();
  });
}
