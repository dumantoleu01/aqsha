import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';

/// Запоминает место [key] → [categoryId]: новое правило или новая категория
/// у существующего, `hits++`. Вызывается и внутри чужой транзакции (импорт
/// выписки пишет места вместе с операциями).
Future<void> rememberPlace(
  AppDatabase db, {
  required String key,
  required int categoryId,
}) async {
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
