import 'package:freezed_annotation/freezed_annotation.dart';

import 'payment_due.dart';

part 'due_status.freezed.dart';

/// Статус платежа на сегодня: оплачен, просрочен на N дней, сегодня или
/// через N дней.
@freezed
sealed class DueStatus with _$DueStatus {
  const factory DueStatus.paid() = DuePaid;
  const factory DueStatus.overdue(int days) = DueOverdue;
  const factory DueStatus.today() = DueToday;
  const factory DueStatus.inDays(int days) = DueInDays;

  /// Статус [due] на день [today] (время не важно).
  factory DueStatus.of(PaymentDue due, DateTime today) {
    if (due.isPaid) return const DueStatus.paid();
    final int days = daysBetween(today, due.date);
    if (days < 0) return DueStatus.overdue(-days);
    if (days == 0) return const DueStatus.today();
    return DueStatus.inDays(days);
  }
}

/// Сколько календарных дней от [from] до [to] (время не важно; назад —
/// отрицательное). Через UTC — без сдвигов перехода на летнее время.
int daysBetween(DateTime from, DateTime to) => DateTime.utc(
  to.year,
  to.month,
  to.day,
).difference(DateTime.utc(from.year, from.month, from.day)).inDays;
