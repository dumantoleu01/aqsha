import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/enums.dart';
import '../domain/transaction_list_item.dart';

/// Лента операций одного статуса (свежие сверху) с именем счёта, счёта
/// перевода и данными категории; [where] — доп. условие на операции и
/// категории (период, поиск).
class LedgerQuery {
  LedgerQuery(this._db) : _to = _db.alias(_db.accounts, 'transfer_account');

  final AppDatabase _db;

  /// Счёт-получатель перевода (та же таблица счетов под другим именем).
  final $AccountsTable _to;

  Stream<List<TransactionListItem>> watch(
    TransactionStatus status, {
    Expression<bool>? where,
  }) {
    final JoinedSelectStatement<HasResultSet, dynamic> query =
        (_db.select(_db.transactions)
              ..where(($TransactionsTable t) => t.status.equalsValue(status))
              ..orderBy(<OrderClauseGenerator<$TransactionsTable>>[
                ($TransactionsTable t) =>
                    OrderingTerm(expression: t.date, mode: OrderingMode.desc),
                ($TransactionsTable t) =>
                    OrderingTerm(expression: t.id, mode: OrderingMode.desc),
              ]))
            .join(<Join<HasResultSet, dynamic>>[
              innerJoin(
                _db.accounts,
                _db.accounts.id.equalsExp(_db.transactions.accountId),
              ),
              leftOuterJoin(
                _to,
                _to.id.equalsExp(_db.transactions.transferAccountId),
              ),
              leftOuterJoin(
                _db.categories,
                _db.categories.id.equalsExp(_db.transactions.categoryId),
              ),
            ]);
    if (where != null) query.where(where);

    return query.watch().map(
      (List<TypedResult> rows) => rows.map(_mapRow).toList(),
    );
  }

  TransactionListItem _mapRow(TypedResult row) {
    final TransactionRow t = row.readTable(_db.transactions);
    final AccountRow a = row.readTable(_db.accounts);
    final AccountRow? to = row.readTableOrNull(_to);
    final CategoryRow? c = row.readTableOrNull(_db.categories);
    return TransactionListItem(
      id: t.id,
      amountMinor: t.amountMinor,
      type: t.type,
      date: t.date,
      accountId: a.id,
      accountName: a.name,
      transferAccountId: to?.id,
      transferAccountName: to?.name,
      currency: a.currency,
      note: t.note,
      merchant: t.merchant,
      categoryId: t.categoryId,
      source: t.source,
      categoryNameKk: c?.nameKk,
      categoryNameRu: c?.nameRu,
      categoryIconCodePoint: c?.iconCodePoint,
      categoryColorValue: c?.colorValue,
    );
  }
}
