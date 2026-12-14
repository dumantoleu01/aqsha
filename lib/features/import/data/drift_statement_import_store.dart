import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../core/database/app_database.dart';
import '../../../core/enums.dart';
import '../../accounts/data/account_balance_before.dart';
import '../../merchant_rules/data/remember_place.dart';
import '../domain/opening_fix.dart';
import '../domain/statement_import_store.dart';

/// Выписка в SQLite одной транзакцией: счета по одному (нужны их номера),
/// цифры карт, операции и переводы пачкой, записи других счетов — в
/// переводы, подтверждённые выпиской черновики, начальные остатки своих
/// счетов, потом места «Моих мест».
/// Ошибка на любой строке — не записывается ничего.
@LazySingleton(as: StatementImportStore)
class DriftStatementImportStore implements StatementImportStore {
  DriftStatementImportStore(this._db);

  final AppDatabase _db;

  @override
  Future<int> save(StatementImportBatch batch) => _db.transaction(() async {
    final Map<int, int> created = <int, int>{};
    for (final NewStatementAccount a in batch.accounts) {
      created[a.tempId] = await _db
          .into(_db.accounts)
          .insert(
            AccountsCompanion.insert(
              name: a.account.name,
              type: a.account.type,
              initialBalanceMinor: Value<int>(a.initialBalanceMinor),
              lastDigits: Value<String?>(a.account.lastDigits),
            ),
          );
    }
    for (final MapEntry<int, String> d in batch.digits.entries) {
      await (_db.update(_db.accounts)
            ..where(($AccountsTable t) => t.id.equals(d.key)))
          .write(AccountsCompanion(lastDigits: Value<String?>(d.value)));
    }
    int account(int id) => id >= 0 ? id : created[id]!;
    await _db.batch(
      (Batch b) => b.insertAll(_db.transactions, <TransactionsCompanion>[
        for (final StatementImportEntry e in batch.entries)
          TransactionsCompanion.insert(
            accountId: account(e.accountId),
            categoryId: Value<int?>(e.isTransfer ? null : e.categoryId),
            amountMinor: e.entry.amountMinor,
            type: e.isTransfer ? EntryType.transfer : e.entry.type,
            transferAccountId: Value<int?>(switch (e.transferAccountId) {
              final int to => account(to),
              null => null,
            }),
            date: e.entry.date,
            note: Value<String?>(e.entry.description),
            importHash: Value<String?>(e.entry.importHash),
            source: const Value<TransactionSource>(TransactionSource.import),
          ),
      ]),
    );
    for (final StatementTransferLink l in batch.links) {
      await (_db.update(
        _db.transactions,
      )..where(($TransactionsTable t) => t.id.equals(l.transactionId))).write(
        TransactionsCompanion(
          accountId: Value<int>(account(l.fromAccountId)),
          transferAccountId: Value<int?>(account(l.toAccountId)),
          type: const Value<EntryType>(EntryType.transfer),
          categoryId: const Value<int?>(null),
          status: const Value<TransactionStatus>(TransactionStatus.confirmed),
        ),
      );
    }
    if (batch.drafts.isNotEmpty) {
      await (_db.update(
        _db.transactions,
      )..where(($TransactionsTable t) => t.id.isIn(batch.drafts))).write(
        const TransactionsCompanion(
          status: Value<TransactionStatus>(TransactionStatus.confirmed),
        ),
      );
    }
    for (final OpeningFix f in batch.openings) {
      await _fixOpening(f);
    }
    for (final MapEntry<String, int> p in batch.places.entries) {
      await rememberPlace(_db, key: p.key, categoryId: p.value);
    }
    return batch.entries.length;
  });

  /// Начальный остаток так, чтобы остаток на начало [OpeningFix.date] был
  /// как в банке (по уже записанному — со ставшими переводами записями).
  Future<void> _fixOpening(OpeningFix f) async {
    final int before = await accountBalanceBefore(_db, f.accountId, f.date);
    if (before == f.bankMinor) return;
    await _db.customUpdate(
      'UPDATE accounts SET initial_balance_minor = '
      'initial_balance_minor + ?1 WHERE id = ?2',
      variables: <Variable<Object>>[
        Variable.withInt(f.bankMinor - before),
        Variable.withInt(f.accountId),
      ],
      updates: <TableInfo<Table, dynamic>>{_db.accounts},
    );
  }
}
