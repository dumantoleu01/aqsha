import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums.dart';
import 'payment_due.dart';
import 'payment_timeline.dart';
import 'recurring_payment.dart';

part 'reminder_plan.freezed.dart';

/// Пуш о платеже [due] в момент [fireAt] (за [daysBefore] дней).
@freezed
abstract class PlannedReminder with _$PlannedReminder {
  const factory PlannedReminder({
    required RecurringPayment payment,
    required PaymentDue due,
    required DateTime fireAt,
    required int daysBefore,
  }) = _PlannedReminder;
}

/// Напоминания приходят в 10:00 по времени телефона.
const int reminderHour = 10;

/// Планируем на 60 дней вперёд.
const int reminderWindowDays = 60;

/// iOS держит не больше 64 запланированных уведомлений — берём с запасом.
const int maxPlannedReminders = 60;

/// За сколько дней до платежа напоминать; выключено — `null`.
int? reminderDaysBefore(PaymentReminder reminder) => switch (reminder) {
  PaymentReminder.off => null,
  PaymentReminder.sameDay => 0,
  PaymentReminder.dayBefore => 1,
  PaymentReminder.threeDaysBefore => 3,
};

/// Пуши по настройке каждого платежа на [reminderWindowDays] дней от [now]:
/// только неоплаченные платежи и только в будущем, самые ранние первыми,
/// не больше [maxPlannedReminders].
List<PlannedReminder> planReminders({
  required List<PaymentTimeline> timelines,
  required DateTime now,
}) {
  final DateTime until = now.add(const Duration(days: reminderWindowDays));
  final List<PlannedReminder> plan =
      <PlannedReminder>[
        for (final PaymentTimeline t in timelines) ..._planOne(t, now, until),
      ]..sort(
        (PlannedReminder a, PlannedReminder b) => a.fireAt.compareTo(b.fireAt),
      );
  return plan.take(maxPlannedReminders).toList();
}

Iterable<PlannedReminder> _planOne(
  PaymentTimeline t,
  DateTime now,
  DateTime until,
) sync* {
  final int? before = reminderDaysBefore(t.payment.reminder);
  if (before == null || t.payment.isArchived) return;
  for (final PaymentDue due in t.dues) {
    final DateTime fireAt = DateTime(
      due.date.year,
      due.date.month,
      due.date.day - before,
      reminderHour,
    );
    if (fireAt.isAfter(until)) return;
    if (due.isPaid || !fireAt.isAfter(now)) continue;
    yield PlannedReminder(
      payment: t.payment,
      due: due,
      fireAt: fireAt,
      daysBefore: before,
    );
  }
}
