import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../core/database/app_database.dart';
import '../../../core/enums.dart';
import '../domain/statement_import_store.dart';

/// Выписка в SQLite одной транзакцией: ошибка на любой строке — не
/// записывается ничего.
@LazySingleton(as: StatementImportStore)
class DriftStatementImportStore implements StatementImportStore {
  DriftStatementImportStore(this._db);

  final AppDatabase _db;

  @override
  Future<int> save(List<StatementImportEntry> entries) => _db.transaction(
    () async {
      await _db.batch(
        (Batch b) => b.insertAll(_db.transactions, <TransactionsCompanion>[
          for (final StatementImportEntry e in entries)
            TransactionsCompanion.insert(
              accountId: e.accountId,
              categoryId: Value<int?>(e.categoryId),
              amountMinor: e.entry.amountMinor,
              type: e.entry.type,
              date: e.entry.date,
              note: Value<String?>(e.entry.description),
              importHash: Value<String?>(e.entry.importHash),
              source: const Value<TransactionSource>(TransactionSource.import),
            ),
        ]),
      );
      return entries.length;
    },
  );
}
