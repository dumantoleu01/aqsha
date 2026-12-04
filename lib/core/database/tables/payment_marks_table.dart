import 'package:drift/drift.dart';

import 'recurring_payments_table.dart';
import 'transactions_table.dart';

/// Отметки «оплачено»: платёж, период (`2026-12`, `2026-12-07`, `2027`) и
/// операция оплаты. Удалили операцию — отметка уходит с ней, платёж снова
/// не оплачен.
@DataClassName('PaymentMarkRow')
class PaymentMarks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get paymentId => integer().references(
    RecurringPayments,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get period => text()();
  IntColumn get transactionId => integer().nullable().references(
    Transactions,
    #id,
    onDelete: KeyAction.cascade,
  )();
  DateTimeColumn get paidAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<Set<Column<Object>>> get uniqueKeys => <Set<Column<Object>>>[
    <Column<Object>>{paymentId, period},
  ];
}
