import 'package:drift/drift.dart';

import '../../enums.dart';
import 'categories_table.dart';

@DataClassName('BudgetRow')
class Budgets extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Категория бюджета; `null` — общий бюджет месяца (на все расходы).
  IntColumn get categoryId => integer().nullable().references(
    Categories,
    #id,
    onDelete: KeyAction.cascade,
  )();
  IntColumn get period =>
      intEnum<BudgetPeriod>().withDefault(Constant(BudgetPeriod.month.index))();

  /// Лимит в тиынах.
  IntColumn get limitMinor => integer()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
