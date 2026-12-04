import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/dashboard/data/analytics_repository_impl.dart';
import 'package:aqsha/features/dashboard/domain/category_spending.dart';
import 'package:aqsha/features/dashboard/domain/period_summary.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late TransactionsRepositoryImpl tx;
  late int accountId;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    tx = TransactionsRepositoryImpl(db);
    accountId = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card),
        );
  });
  tearDown(() => db.close());

  Future<void> add(
    DateTime date,
    int amountMinor, {
    EntryType type = EntryType.expense,
    TransactionStatus status = TransactionStatus.confirmed,
  }) => tx.createTransaction(
    accountId: accountId,
    amountMinor: amountMinor,
    type: type,
    date: date,
    status: status,
  );

  test('расходы периода по датам: только подтверждённые расходы', () async {
    await add(DateTime(2026, 12, 1, 9, 30), 1000);
    await add(DateTime(2026, 12, 1, 21, 5), 250);
    await add(DateTime(2026, 12, 2, 12), 45000, type: EntryType.income);
    await add(DateTime(2026, 12, 3, 8), 700);
    await add(DateTime(2026, 12, 3, 9), 9999, status: TransactionStatus.draft);
    await add(DateTime(2027, 1, 1), 5); // вне периода

    final PeriodSummary s = await AnalyticsRepositoryImpl(
      db,
    ).watchPeriod(DateTime(2026, 12), DateTime(2027)).first;

    expect(s.expenseByDate, <DateTime, int>{
      DateTime(2026, 12, 1): 1250,
      DateTime(2026, 12, 3): 700,
    });
    expect(s.expenseMinor, 1950);
    expect(s.incomeMinor, 45000);
  });

  test('перевод между счетами — не доход и не расход', () async {
    final int cash = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Наличные', type: AccountType.cash),
        );
    await add(DateTime(2026, 12, 2, 10), 800);
    await tx.createTransaction(
      accountId: accountId,
      transferAccountId: cash,
      amountMinor: 50000,
      type: EntryType.transfer,
      date: DateTime(2026, 12, 2, 11),
    );

    final PeriodSummary s = await AnalyticsRepositoryImpl(
      db,
    ).watchPeriod(DateTime(2026, 12), DateTime(2027)).first;

    expect((s.incomeMinor, s.expenseMinor), (0, 800));
    expect(s.expenseByDate, <DateTime, int>{DateTime(2026, 12, 2): 800});
    expect(s.expenseByCategory.map((CategorySpending c) => c.totalMinor), <int>[
      800,
    ]);
  });

  test('запись задним числом попадает в свой день и месяц', () async {
    // Записали сегодня (4 декабря), но с датой 28 ноября.
    await add(DateTime(2026, 11, 28, 19), 1200);
    await add(DateTime(2026, 12, 4, 9), 300);

    final AnalyticsRepositoryImpl analytics = AnalyticsRepositoryImpl(db);
    final PeriodSummary november = await analytics
        .watchPeriod(DateTime(2026, 11), DateTime(2026, 12))
        .first;
    final PeriodSummary december = await analytics
        .watchPeriod(DateTime(2026, 12), DateTime(2027))
        .first;

    expect(november.expenseByDate, <DateTime, int>{
      DateTime(2026, 11, 28): 1200,
    });
    expect(december.expenseMinor, 300);
  });
}
