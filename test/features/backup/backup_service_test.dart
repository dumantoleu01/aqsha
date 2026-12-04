import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/backup/data/backup_service.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('экспорт и восстановление переносят данные на другое устройство',
      () async {
    final AppDatabase src = AppDatabase.forTesting(NativeDatabase.memory());
    final int accId = await src.into(src.accounts).insert(
          AccountsCompanion.insert(
            name: 'Касса',
            type: AccountType.cash,
            initialBalanceMinor: const Value<int>(100000),
          ),
        );
    await src.into(src.transactions).insert(
          TransactionsCompanion.insert(
            accountId: accId,
            amountMinor: 5000,
            type: EntryType.expense,
            date: DateTime(2026, 6, 26),
          ),
        );
    final String json = await BackupService(src).exportJson();
    await src.close();

    final AppDatabase dst = AppDatabase.forTesting(NativeDatabase.memory());
    final BackupSummary summary = await BackupService(dst).restoreJson(json);

    final List<AccountRow> accs = await dst.select(dst.accounts).get();
    final List<TransactionRow> txs = await dst.select(dst.transactions).get();
    expect(
      accs.any((AccountRow a) =>
          a.name == 'Касса' && a.initialBalanceMinor == 100000),
      isTrue,
    );
    expect(txs, hasLength(1));
    expect(txs.single.amountMinor, 5000);
    expect(summary.transactions, 1);
    await dst.close();
  });

  test(
    'обязательные платежи и отметки переезжают вместе с операциями',
    () async {
      final AppDatabase src = AppDatabase.forTesting(NativeDatabase.memory());
      final int accId = await src
          .into(src.accounts)
          .insert(
            AccountsCompanion.insert(
              name: 'Kaspi Gold',
              type: AccountType.card,
            ),
          );
      final int txId = await src
          .into(src.transactions)
          .insert(
            TransactionsCompanion.insert(
              accountId: accId,
              amountMinor: 4165000,
              type: EntryType.expense,
              date: DateTime(2026, 11, 20),
            ),
          );
      final int paymentId = await src
          .into(src.recurringPayments)
          .insert(
            RecurringPaymentsCompanion.insert(
              name: 'Kaspi рассрочка',
              kind: PaymentKind.installment,
              amountMinor: 4165000,
              accountId: accId,
              frequency: PaymentFrequency.monthly,
              scheduleDay: 20,
              startDate: DateTime(2026, 11, 1),
              totalCount: const Value<int?>(12),
              paidBeforeCount: const Value<int>(5),
              reminder: const Value<PaymentReminder>(PaymentReminder.dayBefore),
            ),
          );
      await src
          .into(src.paymentMarks)
          .insert(
            PaymentMarksCompanion.insert(
              paymentId: paymentId,
              period: '2026-11',
              transactionId: Value<int?>(txId),
            ),
          );
      final String json = await BackupService(src).exportJson();
      await src.close();

      final AppDatabase dst = AppDatabase.forTesting(NativeDatabase.memory());
      final BackupSummary summary = await BackupService(dst).restoreJson(json);

      final RecurringPaymentRow p = await dst
          .select(dst.recurringPayments)
          .getSingle();
      expect(p.name, 'Kaspi рассрочка');
      expect((p.totalCount, p.paidBeforeCount), (12, 5));
      expect(p.reminder, PaymentReminder.dayBefore);
      final PaymentMarkRow m = await dst.select(dst.paymentMarks).getSingle();
      expect((m.paymentId, m.period, m.transactionId), (p.id, '2026-11', txId));
      expect(summary.payments, 1);
      await dst.close();
    },
  );
}
