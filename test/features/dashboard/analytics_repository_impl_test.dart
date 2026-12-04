import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/dashboard/data/analytics_repository_impl.dart';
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
}
