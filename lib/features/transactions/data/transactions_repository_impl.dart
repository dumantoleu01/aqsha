import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../core/database/app_database.dart';
import '../../../core/enums.dart';
import '../domain/transaction.dart';
import '../domain/transaction_list_item.dart';
import '../domain/transactions_repository.dart';
import 'ledger_query.dart';
import 'transaction_row_mapping.dart';

@LazySingleton(as: TransactionsRepository)
class TransactionsRepositoryImpl implements TransactionsRepository {
  TransactionsRepositoryImpl(this._db) : _ledger = LedgerQuery(_db);

  final AppDatabase _db;
  final LedgerQuery _ledger;

  @override
  Stream<List<TransactionListItem>> watchTransactions() =>
      _ledger.watch(TransactionStatus.confirmed);

  @override
  Stream<List<TransactionListItem>> watchDrafts() =>
      _ledger.watch(TransactionStatus.draft);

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
    int? transferAccountId,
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
            transferAccountId: Value<int?>(transferAccountId),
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
  Future<Transaction?> findById(int id) async {
    final TransactionRow? row = await (_db.select(
      _db.transactions,
    )..where(($TransactionsTable t) => t.id.equals(id))).getSingleOrNull();
    return row?.toDomain();
  }

  @override
  Future<void> updateTransaction(Transaction transaction) =>
      _write(<int>{transaction.id}, transaction.editableFields);

  @override
  Future<void> setCategory(Set<int> ids, int categoryId) =>
      _write(ids, TransactionsCompanion(categoryId: Value<int?>(categoryId)));

  @override
  Future<void> setAccount(Set<int> ids, int accountId) =>
      _write(ids, TransactionsCompanion(accountId: Value<int>(accountId)));

  @override
  Future<void> confirmDraft(int id, {int? categoryId, int? accountId}) =>
      _write(
        <int>{id},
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

  @override
  Future<void> revertToDraft(int id, {required int? categoryId}) => _write(
    <int>{id},
    TransactionsCompanion(
      status: const Value<TransactionStatus>(TransactionStatus.draft),
      categoryId: Value<int?>(categoryId),
    ),
  );

  Future<void> _write(Set<int> ids, TransactionsCompanion fields) async {
    if (ids.isEmpty) return;
    await (_db.update(
      _db.transactions,
    )..where(($TransactionsTable t) => t.id.isIn(ids))).write(fields);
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
  Future<void> deleteTransaction(int id) => deleteTransactions(<int>{id});

  @override
  Future<List<Transaction>> deleteTransactions(Set<int> ids) {
    return _db.transaction(() async {
      final List<TransactionRow> rows = await (_db.select(
        _db.transactions,
      )..where(($TransactionsTable t) => t.id.isIn(ids))).get();
      await (_db.delete(
        _db.transactions,
      )..where(($TransactionsTable t) => t.id.isIn(ids))).go();
      return rows.map((TransactionRow r) => r.toDomain()).toList();
    });
  }

  @override
  Future<void> restoreTransactions(List<Transaction> deleted) async {
    await _db.batch(
      (Batch b) => b.insertAll(
        _db.transactions,
        deleted.map((Transaction t) => t.fullRow),
      ),
    );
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
    return row?.toDomain();
  }

  @override
  Future<List<Transaction>> findInRange({
    required DateTime from,
    required DateTime to,
  }) async {
    final List<TransactionRow> rows = await (_db.select(
      _db.transactions,
    )..where(($TransactionsTable t) => t.date.isBetweenValues(from, to))).get();
    return rows.map((TransactionRow r) => r.toDomain()).toList();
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
}
