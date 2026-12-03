import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../core/database/app_database.dart';
import '../../../core/enums.dart';
import '../domain/transaction.dart';
import '../domain/transaction_list_item.dart';
import '../domain/transactions_repository.dart';

@LazySingleton(as: TransactionsRepository)
class TransactionsRepositoryImpl implements TransactionsRepository {
  TransactionsRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Stream<List<TransactionListItem>> watchTransactions() =>
      _watchByStatus(TransactionStatus.confirmed);

  @override
  Stream<List<TransactionListItem>> watchDrafts() =>
      _watchByStatus(TransactionStatus.draft);

  Stream<List<TransactionListItem>> _watchByStatus(TransactionStatus status) {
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
                _db.categories,
                _db.categories.id.equalsExp(_db.transactions.categoryId),
              ),
            ]);

    return query.watch().map(
      (List<TypedResult> rows) => rows.map(_mapRow).toList(),
    );
  }

  TransactionListItem _mapRow(TypedResult row) {
    final TransactionRow t = row.readTable(_db.transactions);
    final AccountRow a = row.readTable(_db.accounts);
    final CategoryRow? c = row.readTableOrNull(_db.categories);
    return TransactionListItem(
      id: t.id,
      amountMinor: t.amountMinor,
      type: t.type,
      date: t.date,
      accountName: a.name,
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

  @override
  Future<int> createTransaction({
    required int accountId,
    int? categoryId,
    required int amountMinor,
    required EntryType type,
    required DateTime date,
    String? note,
    String? merchant,
    String? importHash,
    TransactionStatus? status,
    TransactionSource? source,
  }) {
    return _db
        .into(_db.transactions)
        .insert(
          TransactionsCompanion.insert(
            accountId: accountId,
            categoryId: Value<int?>(categoryId),
            amountMinor: amountMinor,
            type: type,
            date: date,
            note: Value<String?>(note),
            merchant: Value<String?>(merchant),
            importHash: Value<String?>(importHash),
            status: status == null
                ? const Value<TransactionStatus>.absent()
                : Value<TransactionStatus>(status),
            source: source == null
                ? const Value<TransactionSource>.absent()
                : Value<TransactionSource>(source),
          ),
        );
  }

  @override
  Future<void> confirmDraft(int id, {int? categoryId, int? accountId}) async {
    await (_db.update(
      _db.transactions,
    )..where(($TransactionsTable t) => t.id.equals(id))).write(
      TransactionsCompanion(
        status: const Value<TransactionStatus>(TransactionStatus.confirmed),
        categoryId: categoryId == null
            ? const Value<int?>.absent()
            : Value<int?>(categoryId),
        accountId: accountId == null
            ? const Value<int>.absent()
            : Value<int>(accountId),
      ),
    );
  }

  @override
  Future<void> revertToDraft(int id, {required int? categoryId}) async {
    await (_db.update(
      _db.transactions,
    )..where(($TransactionsTable t) => t.id.equals(id))).write(
      TransactionsCompanion(
        status: const Value<TransactionStatus>(TransactionStatus.draft),
        categoryId: Value<int?>(categoryId),
      ),
    );
  }

  @override
  Stream<DateTime?> watchLatestAutoCaptureAt() {
    final Expression<DateTime> latest = _db.transactions.date.max();
    final JoinedSelectStatement<$TransactionsTable, TransactionRow> query =
        _db.selectOnly(_db.transactions)
          ..addColumns(<Expression<Object>>[latest])
          ..where(
            _db.transactions.source.equalsValue(TransactionSource.walletPay) |
                _db.transactions.source.equalsValue(TransactionSource.autoPush),
          );
    return query.watchSingle().map((TypedResult r) => r.read(latest));
  }

  @override
  Future<void> deleteTransaction(int id) async {
    await (_db.delete(
      _db.transactions,
    )..where(($TransactionsTable t) => t.id.equals(id))).go();
  }

  @override
  Future<Set<String>> findExistingHashes(List<String> hashes) async {
    if (hashes.isEmpty) return <String>{};
    final List<TransactionRow> rows = await (_db.select(
      _db.transactions,
    )..where(($TransactionsTable t) => t.importHash.isIn(hashes))).get();
    return rows
        .map((TransactionRow r) => r.importHash)
        .whereType<String>()
        .toSet();
  }

  @override
  Future<Transaction?> findByImportHash(String hash) async {
    final TransactionRow? row =
        await (_db.select(_db.transactions)
              ..where(($TransactionsTable t) => t.importHash.equals(hash))
              ..limit(1))
            .getSingleOrNull();
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<List<Transaction>> findInRange({
    required DateTime from,
    required DateTime to,
  }) async {
    final List<TransactionRow> rows = await (_db.select(
      _db.transactions,
    )..where(($TransactionsTable t) => t.date.isBetweenValues(from, to))).get();
    return rows.map(_toDomain).toList();
  }

  @override
  Future<Map<int, int>> countConfirmedByCategory({
    required DateTime since,
    required EntryType type,
  }) async {
    final Expression<int> count = _db.transactions.id.count();
    final List<TypedResult> rows =
        await (_db.selectOnly(_db.transactions)
              ..addColumns(<Expression<Object>>[
                _db.transactions.categoryId,
                count,
              ])
              ..where(
                _db.transactions.categoryId.isNotNull() &
                    _db.transactions.type.equalsValue(type) &
                    _db.transactions.status.equalsValue(
                      TransactionStatus.confirmed,
                    ) &
                    _db.transactions.date.isBiggerOrEqualValue(since),
              )
              ..groupBy(<Expression<Object>>[_db.transactions.categoryId]))
            .get();
    return <int, int>{
      for (final TypedResult r in rows)
        r.read(_db.transactions.categoryId)!: r.read(count)!,
    };
  }

  Transaction _toDomain(TransactionRow r) => Transaction(
    id: r.id,
    accountId: r.accountId,
    categoryId: r.categoryId,
    amountMinor: r.amountMinor,
    type: r.type,
    date: r.date,
    note: r.note,
    merchant: r.merchant,
    source: r.source,
    status: r.status,
  );
}
