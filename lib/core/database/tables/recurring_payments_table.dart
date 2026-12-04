import 'package:drift/drift.dart';

import '../../enums.dart';
import 'accounts_table.dart';
import 'categories_table.dart';

/// Обязательные платежи: рассрочки, кредиты, подписки, коммуналка.
@DataClassName('RecurringPaymentRow')
class RecurringPayments extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  IntColumn get kind => intEnum<PaymentKind>()();

  /// Сумма одного платежа в тиынах.
  IntColumn get amountMinor => integer()();
  IntColumn get accountId =>
      integer().references(Accounts, #id, onDelete: KeyAction.cascade)();
  IntColumn get categoryId => integer().nullable().references(
    Categories,
    #id,
    onDelete: KeyAction.setNull,
  )();

  /// Расписание: ежемесячно — число (1…31), еженедельно — день недели
  /// (1 — пн … 7 — вс), ежегодно — число месяца [scheduleMonth].
  IntColumn get frequency => intEnum<PaymentFrequency>()();
  IntColumn get scheduleDay => integer()();
  IntColumn get scheduleMonth => integer().withDefault(const Constant(1))();

  /// С какого дня считаются платежи.
  DateTimeColumn get startDate => dateTime()();

  /// Рассрочка и кредит: всего платежей и сколько оплачено до учёта.
  IntColumn get totalCount => integer().nullable()();
  IntColumn get paidBeforeCount => integer().withDefault(const Constant(0))();
  IntColumn get reminder => intEnum<PaymentReminder>().withDefault(
    Constant(PaymentReminder.off.index),
  )();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
