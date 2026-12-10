import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';

/// Категории, которые за местом не запоминаются: «Для себя» — разовые
/// покупки себе в любом магазине. Сравнение — без регистра и пробелов.
const Set<String> _notRemembered = <String>{'для себя', 'өзіме'};

/// Запоминает место [key] → [categoryId]: новое правило или новая категория
/// у существующего, `hits++`. Вызывается и внутри чужой транзакции (импорт
/// выписки пишет места вместе с операциями). Категория «Для себя» место
/// не меняет — ни новое, ни уже запомненное.
Future<void> rememberPlace(
  AppDatabase db, {
  required String key,
  required int categoryId,
}) async {
  if (await _isNotRemembered(db, categoryId)) return;
  final DateTime now = DateTime.now();
  await db
      .into(db.merchantRules)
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
          target: <Column<Object>>[db.merchantRules.key],
        ),
      );
}

Future<bool> _isNotRemembered(AppDatabase db, int categoryId) async {
  final CategoryRow? c = await (db.select(
    db.categories,
  )..where(($CategoriesTable t) => t.id.equals(categoryId))).getSingleOrNull();
  if (c == null) return false;
  return _notRemembered.contains(c.nameRu.trim().toLowerCase()) ||
      _notRemembered.contains(c.nameKk.trim().toLowerCase());
}
