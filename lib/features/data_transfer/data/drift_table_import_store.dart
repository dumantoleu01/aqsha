import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../core/database/app_database.dart';
import '../../../core/enums.dart';
import '../domain/table_import_plan.dart';
import '../domain/table_import_store.dart';

/// Импорт в SQLite одной транзакцией: счета и категории по одному (нужны
/// их номера), операции — пачкой.
@LazySingleton(as: TableImportStore)
class DriftTableImportStore implements TableImportStore {
  DriftTableImportStore(this._db);

  final AppDatabase _db;

  @override
  Future<int> save(TableImportBatch batch) => _db.transaction(() async {
    final Map<int, int> accounts = <int, int>{};
    final Map<int, int> categories = <int, int>{};
    for (final PlannedAccount a in batch.accounts) {
      accounts[a.tempId] = await _db
          .into(_db.accounts)
          .insert(
            AccountsCompanion.insert(
              name: a.name,
              type: a.type,
              currency: Value<String>(a.currency),
              initialBalanceMinor: Value<int>(a.initialBalanceMinor),
              isArchived: Value<bool>(a.archived),
              lastDigits: Value<String?>(a.lastDigits),
            ),
          );
    }
    for (final PlannedCategory c in batch.categories) {
      categories[c.tempId] = await _db
          .into(_db.categories)
          .insert(
            CategoriesCompanion.insert(
              nameKk: c.nameKk,
              nameRu: c.nameRu,
              type: c.type,
              iconCodePoint: Value<int?>(c.iconCodePoint),
              colorValue: Value<int?>(c.colorValue),
              isArchived: Value<bool>(c.archived),
            ),
          );
    }
    int? account(int? id) => id == null || id >= 0 ? id : accounts[id];
    int? category(int? id) => id == null || id >= 0 ? id : categories[id];
    await _db.batch(
      (Batch b) => b.insertAll(_db.transactions, <TransactionsCompanion>[
        for (final TableImportEntry e in batch.entries)
          TransactionsCompanion.insert(
            accountId: account(e.accountId)!,
            categoryId: Value<int?>(category(e.categoryId)),
            transferAccountId: Value<int?>(account(e.transferAccountId)),
            amountMinor: e.draft.amountMinor,
            type: e.draft.type,
            date: e.draft.date,
            note: Value<String?>(e.draft.note),
            merchant: Value<String?>(e.draft.merchant),
            importHash: Value<String?>(e.draft.importHash),
            source: const Value<TransactionSource>(TransactionSource.import),
          ),
      ]),
    );
    return batch.entries.length;
  });
}
