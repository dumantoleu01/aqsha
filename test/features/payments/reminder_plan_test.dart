import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/payments/domain/payment_mark.dart';
import 'package:aqsha/features/payments/domain/payment_schedule.dart';
import 'package:aqsha/features/payments/domain/payment_timeline.dart';
import 'package:aqsha/features/payments/domain/recurring_payment.dart';
import 'package:aqsha/features/payments/domain/reminder_plan.dart';
import 'package:flutter_test/flutter_test.dart';

PaymentTimeline timeline(
  PaymentReminder reminder, {
  int id = 1,
  PaymentSchedule schedule = const PaymentSchedule.monthly(20),
  List<String> paid = const <String>[],
}) => PaymentTimeline(
  payment: RecurringPayment(
    id: id,
    name: 'Kaspi рассрочка iPhone 15',
    kind: PaymentKind.installment,
    amountMinor: 2500000,
    accountId: 1,
    schedule: schedule,
    startDate: DateTime(2026, 12, 1),
    reminder: reminder,
  ),
  marks: <PaymentMark>[
    for (final String p in paid)
      PaymentMark(
        id: 1,
        paymentId: id,
        period: p,
        paidAt: DateTime(2026, 12, 1),
      ),
  ],
);

List<DateTime> fireTimes(List<PaymentTimeline> t, DateTime now) => <DateTime>[
  for (final PlannedReminder r in planReminders(timelines: t, now: now))
    r.fireAt,
];

void main() {
  final DateTime now = DateTime(2026, 12, 12, 9);

  test('за день, в день и за 3 дня — в 10:00 на 60 дней вперёд', () {
    expect(
      fireTimes(<PaymentTimeline>[timeline(PaymentReminder.dayBefore)], now),
      <DateTime>[DateTime(2026, 12, 19, 10), DateTime(2027, 1, 19, 10)],
    );
    expect(
      fireTimes(<PaymentTimeline>[
        timeline(PaymentReminder.sameDay),
      ], now).first,
      DateTime(2026, 12, 20, 10),
    );
    expect(
      fireTimes(<PaymentTimeline>[
        timeline(PaymentReminder.threeDaysBefore),
      ], now).first,
      DateTime(2026, 12, 17, 10),
    );
  });

  test('прошедшее время, оплаченные и выключенные — без напоминаний', () {
    expect(
      fireTimes(<PaymentTimeline>[
        timeline(PaymentReminder.sameDay),
      ], DateTime(2026, 12, 20, 11)).first,
      DateTime(2027, 1, 20, 10),
    );
    expect(
      fireTimes(<PaymentTimeline>[
        timeline(PaymentReminder.dayBefore, paid: <String>['2026-12']),
      ], now).first,
      DateTime(2027, 1, 19, 10),
    );
    expect(
      fireTimes(<PaymentTimeline>[timeline(PaymentReminder.off)], now),
      isEmpty,
    );
  });

  test('сколько дней до платежа — у каждого напоминания', () {
    final PlannedReminder r = planReminders(
      timelines: <PaymentTimeline>[timeline(PaymentReminder.threeDaysBefore)],
      now: now,
    ).first;
    expect(r.daysBefore, 3);
    expect(r.due.date, DateTime(2026, 12, 20));
    expect(r.payment.id, 1);
  });

  test('не больше 60 (лимит iOS — 64), самые ранние', () {
    final List<PaymentTimeline> many = <PaymentTimeline>[
      for (int i = 1; i <= 10; i++)
        timeline(
          PaymentReminder.sameDay,
          id: i,
          schedule: PaymentSchedule.weekly(i % 7 + 1),
        ),
    ];
    final List<DateTime> times = fireTimes(many, now);
    expect(times, hasLength(maxPlannedReminders));
    expect(maxPlannedReminders, lessThanOrEqualTo(64));
    expect(times, orderedEquals(<DateTime>[...times]..sort()));
    expect(times.last.isBefore(DateTime(2027, 2, 10)), isTrue);
  });
}
