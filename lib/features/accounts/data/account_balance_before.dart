import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/enums.dart';

/// Остаток счёта [accountId] до даты [date]: стартовый + подтверждённые
/// операции счёта с датой раньше [date] (доход «+», расход и перевод со
/// счёта «−») + переводы на него. Счёта нет — 0.
Future<int> accountBalanceBefore(
  AppDatabase db,
  int accountId,
  DateTime date,
) async {
  final QueryRow? row = await db
      .customSelect(
        'SELECT (a.initial_balance_minor'
        ' + COALESCE((SELECT SUM(CASE WHEN t.type = ?1'
        '   THEN t.amount_minor ELSE -t.amount_minor END)'
        '   FROM transactions t'
        '   WHERE t.account_id = a.id AND t.status = ?2 AND t.date < ?4), 0)'
        ' + COALESCE((SELECT SUM(t.amount_minor) FROM transactions t'
        '   WHERE t.transfer_account_id = a.id AND t.type = ?3'
        '     AND t.status = ?2 AND t.date < ?4), 0)'
        ') AS balance '
        'FROM accounts a WHERE a.id = ?5',
        variables: <Variable<Object>>[
          Variable.withInt(EntryType.income.index),
          Variable.withInt(TransactionStatus.confirmed.index),
          Variable.withInt(EntryType.transfer.index),
          Variable.withDateTime(date),
          Variable.withInt(accountId),
        ],
        readsFrom: <ResultSetImplementation<dynamic, dynamic>>{
          db.accounts,
          db.transactions,
        },
      )
      .getSingleOrNull();
  return row?.read<int>('balance') ?? 0;
}
