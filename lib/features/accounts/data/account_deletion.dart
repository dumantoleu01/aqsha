import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/enums.dart';
import '../domain/account_usage.dart';

/// Сколько у счёта [id] операций (с черновиками и переводами на себя),
/// переводов с другими счетами и регулярных платежей.
Future<AccountUsage> accountUsageOf(AppDatabase db, int id) async {
  final QueryRow row = await db
      .customSelect(
        'SELECT'
        ' (SELECT COUNT(*) FROM transactions WHERE account_id = ?1'
        '   AND (transfer_account_id IS NULL OR transfer_account_id = ?1))'
        '   AS entries,'
        ' (SELECT COUNT(*) FROM transactions WHERE'
        '   (account_id = ?1 AND transfer_account_id <> ?1)'
        '   OR (transfer_account_id = ?1 AND account_id <> ?1)) AS transfers,'
        ' (SELECT COUNT(*) FROM recurring_payments WHERE account_id = ?1)'
        '   AS payments',
        variables: <Variable<Object>>[Variable.withInt(id)],
        readsFrom: <ResultSetImplementation<dynamic, dynamic>>{
          db.transactions,
          db.recurringPayments,
        },
      )
      .getSingle();
  return AccountUsage(
    entries: row.read<int>('entries'),
    transfers: row.read<int>('transfers'),
    payments: row.read<int>('payments'),
  );
}

/// Удаляет счёт [id] одной транзакцией: переводы с другими счетами — в их
/// обычный расход (уходило с них) или доход (приходило к ним) без отпечатка
/// строки выписки (он мог быть строкой удалённого счёта и не пустил бы её в
/// новый счёт; свою строку выписка узнает по сумме и дню), платежи — на
/// [heirId], отметки «оплачено» — без операции; потом операции, привязки
/// автозаписи и сам счёт.
Future<void> deleteAccountOf(AppDatabase db, int id, {required int heirId}) =>
    db.transaction(() async {
      Future<void> run(
        String sql,
        Set<TableInfo<Table, dynamic>> tables, [
        List<Variable<Object>> extra = const <Variable<Object>>[],
      ]) => db.customUpdate(
        sql,
        variables: <Variable<Object>>[Variable.withInt(id), ...extra],
        updates: tables,
      );

      await run(
        'UPDATE transactions SET type = ?2, transfer_account_id = NULL,'
        ' import_hash = NULL '
        'WHERE transfer_account_id = ?1 AND account_id <> ?1',
        <TableInfo<Table, dynamic>>{db.transactions},
        <Variable<Object>>[Variable.withInt(EntryType.expense.index)],
      );
      await run(
        'UPDATE transactions SET type = ?2, account_id = transfer_account_id,'
        ' transfer_account_id = NULL, import_hash = NULL '
        'WHERE account_id = ?1 AND transfer_account_id <> ?1',
        <TableInfo<Table, dynamic>>{db.transactions},
        <Variable<Object>>[Variable.withInt(EntryType.income.index)],
      );
      await run(
        'UPDATE recurring_payments SET account_id = ?2 WHERE account_id = ?1',
        <TableInfo<Table, dynamic>>{db.recurringPayments},
        <Variable<Object>>[Variable.withInt(heirId)],
      );
      await run(
        'UPDATE payment_marks SET transaction_id = NULL WHERE transaction_id '
        'IN (SELECT id FROM transactions WHERE account_id = ?1)',
        <TableInfo<Table, dynamic>>{db.paymentMarks},
      );
      await run(
        'DELETE FROM transactions WHERE account_id = ?1',
        <TableInfo<Table, dynamic>>{db.transactions},
      );
      await run(
        'DELETE FROM source_accounts WHERE account_id = ?1',
        <TableInfo<Table, dynamic>>{db.sourceAccounts},
      );
      await run(
        'DELETE FROM accounts WHERE id = ?1',
        <TableInfo<Table, dynamic>>{db.accounts},
      );
    });
