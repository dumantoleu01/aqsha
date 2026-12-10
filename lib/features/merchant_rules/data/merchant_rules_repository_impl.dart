import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../core/database/app_database.dart';
import '../domain/merchant_rule.dart';
import '../domain/merchant_rules_repository.dart';
import 'remember_place.dart';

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
  Future<void> remember({required String key, required int categoryId}) =>
      rememberPlace(_db, key: key, categoryId: categoryId);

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
