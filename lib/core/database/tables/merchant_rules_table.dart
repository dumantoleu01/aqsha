import 'package:drift/drift.dart';

import 'categories_table.dart';

/// Запомненные места: ключ продавца → категория.
@DataClassName('MerchantRuleRow')
class MerchantRules extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Нормализованный ключ продавца (`MerchantKey.normalize`).
  TextColumn get key => text().unique()();

  /// Правило без категории бессмысленно — удаляется вместе с ней.
  IntColumn get categoryId =>
      integer().references(Categories, #id, onDelete: KeyAction.cascade)();

  /// Сколько раз правило подтверждали.
  IntColumn get hits => integer().withDefault(const Constant(0))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
