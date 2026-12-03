import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../core/database/app_database.dart';
import '../domain/source_accounts_repository.dart';

@LazySingleton(as: SourceAccountsRepository)
class SourceAccountsRepositoryImpl implements SourceAccountsRepository {
  SourceAccountsRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Future<int?> findAccountId(String sourceKey) async {
    final SourceAccountRow? row =
        await (_db.select(
              _db.sourceAccounts,
            )..where(($SourceAccountsTable t) => t.sourceKey.equals(sourceKey)))
            .getSingleOrNull();
    return row?.accountId;
  }

  @override
  Future<void> save({required String sourceKey, required int accountId}) async {
    await _db
        .into(_db.sourceAccounts)
        .insert(
          SourceAccountsCompanion.insert(
            sourceKey: sourceKey,
            accountId: accountId,
          ),
          onConflict: DoUpdate(
            ($SourceAccountsTable old) =>
                SourceAccountsCompanion(accountId: Value<int>(accountId)),
            target: <Column<Object>>[_db.sourceAccounts.sourceKey],
          ),
        );
  }
}
