import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../core/database/app_database.dart';
import '../domain/merchant_rule.dart';
import '../domain/merchant_rules_repository.dart';

@LazySingleton(as: MerchantRulesRepository)
class MerchantRulesRepositoryImpl implements MerchantRulesRepository {
  MerchantRulesRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Stream<List<MerchantRule>> watchRules() {
    final SimpleSelectStatement<$MerchantRulesTable, MerchantRuleRow> query =
        _db.select(_db.merchantRules)
          ..orderBy(<OrderClauseGenerator<$MerchantRulesTable>>[
            ($MerchantRulesTable t) =>
                OrderingTerm(expression: t.updatedAt, mode: OrderingMode.desc),
            ($MerchantRulesTable t) =>
                OrderingTerm(expression: t.id, mode: OrderingMode.desc),
          ]);
    return query.watch().map(
      (List<MerchantRuleRow> rows) => rows.map(_map).toList(),
    );
  }

  MerchantRule _map(MerchantRuleRow r) => MerchantRule(
    id: r.id,
    key: r.key,
    categoryId: r.categoryId,
    hits: r.hits,
    updatedAt: r.updatedAt,
  );

  @override
  Future<int?> findCategoryId(String key) async {
    final MerchantRuleRow? row = await (_db.select(
      _db.merchantRules,
    )..where(($MerchantRulesTable t) => t.key.equals(key))).getSingleOrNull();
    return row?.categoryId;
  }

  @override
  Future<void> remember({required String key, required int categoryId}) async {
    final DateTime now = DateTime.now();
    await _db
        .into(_db.merchantRules)
        .insert(
          MerchantRulesCompanion.insert(
            key: key,
            categoryId: categoryId,
            hits: const Value<int>(1),
            updatedAt: Value<DateTime>(now),
          ),
          onConflict: DoUpdate(
            ($MerchantRulesTable old) => MerchantRulesCompanion.custom(
              categoryId: Variable<int>(categoryId),
              hits: old.hits + const Constant<int>(1),
              updatedAt: Variable<DateTime>(now),
            ),
            target: <Column<Object>>[_db.merchantRules.key],
          ),
        );
  }

  @override
  Future<void> changeCategory(int id, int categoryId) async {
    await (_db.update(_db.merchantRules)
          ..where(($MerchantRulesTable t) => t.id.equals(id)))
        .write(MerchantRulesCompanion(categoryId: Value<int>(categoryId)));
  }

  @override
  Future<void> deleteRule(int id) async {
    await (_db.delete(
      _db.merchantRules,
    )..where(($MerchantRulesTable t) => t.id.equals(id))).go();
  }
}
