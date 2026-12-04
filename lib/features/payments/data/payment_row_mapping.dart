import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/enums.dart';
import '../domain/payment_mark.dart';
import '../domain/payment_schedule.dart';
import '../domain/recurring_payment.dart';

/// Строка БД ↔ платёж.
extension RecurringPaymentRowMapping on RecurringPaymentRow {
  RecurringPayment toDomain() => RecurringPayment(
    id: id,
    name: name,
    kind: kind,
    amountMinor: amountMinor,
    accountId: accountId,
    categoryId: categoryId,
    schedule: PaymentSchedule(
      frequency: frequency,
      day: scheduleDay,
      month: scheduleMonth,
    ),
    startDate: startDate,
    totalCount: totalCount,
    paidBeforeCount: paidBeforeCount,
    reminder: reminder,
    isArchived: isArchived,
  );
}

extension RecurringPaymentFields on RecurringPayment {
  /// Поля для вставки и правки (без id и архивности).
  RecurringPaymentsCompanion get fields => RecurringPaymentsCompanion(
    name: Value<String>(name),
    kind: Value<PaymentKind>(kind),
    amountMinor: Value<int>(amountMinor),
    accountId: Value<int>(accountId),
    categoryId: Value<int?>(categoryId),
    frequency: Value<PaymentFrequency>(schedule.frequency),
    scheduleDay: Value<int>(schedule.day),
    scheduleMonth: Value<int>(schedule.month),
    startDate: Value<DateTime>(startDate),
    totalCount: Value<int?>(totalCount),
    paidBeforeCount: Value<int>(paidBeforeCount),
    reminder: Value<PaymentReminder>(reminder),
  );
}

extension PaymentMarkRowMapping on PaymentMarkRow {
  PaymentMark toDomain() => PaymentMark(
    id: id,
    paymentId: paymentId,
    period: period,
    transactionId: transactionId,
    paidAt: paidAt,
  );
}
