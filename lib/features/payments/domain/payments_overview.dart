import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/calendar/calendar_month.dart';
import '../../transactions/domain/transaction_list_item.dart';
import 'due_payment.dart';
import 'payment_due.dart';
import 'payment_mark.dart';
import 'payment_match.dart';
import 'payment_timeline.dart';
import 'recurring_payment.dart';

part 'payments_overview.freezed.dart';

/// Экран «Платежи»: итог месяца, «Скоро», «Оплачено в этом месяце», все
/// платежи по ближайшей дате и архив.
@freezed
abstract class PaymentsOverview with _$PaymentsOverview {
  const factory PaymentsOverview({
    required DateTime today,
    required List<DuePayment> soon,
    required List<DuePayment> paidThisMonth,
    required List<PaymentTimeline> all,
    required List<RecurringPayment> archived,

    /// Платежи месяца (и просроченные до него): всего и неоплачено.
    required int monthTotalMinor,
    required int monthLeftMinor,
    required int monthDueCount,
    required int monthPaidCount,
  }) = _PaymentsOverview;

  /// Из активных [payments], архива, отметок и недавних трат [expenses]
  /// (для «Это она?»).
  factory PaymentsOverview.build({
    required DateTime today,
    required List<RecurringPayment> payments,
    required List<RecurringPayment> archived,
    required List<PaymentMark> marks,
    required List<TransactionListItem> expenses,
  }) {
    final List<PaymentTimeline> timelines = PaymentTimeline.all(
      payments,
      marks,
    );
    final Map<int, PaymentMatch> matches = findPaymentMatches(
      timelines: timelines,
      expenses: expenses,
      linkedTransactionIds: <int>{
        for (final PaymentMark m in marks) ?m.transactionId,
      },
      today: today,
    );
    final List<DuePayment> month = _monthDues(timelines, today);
    final List<DuePayment> unpaid = <DuePayment>[
      for (final DuePayment d in month)
        if (!d.due.isPaid) d,
    ];
    return PaymentsOverview(
      today: today,
      soon: <DuePayment>[
        for (final DuePayment d in soonDues(timelines, today))
          d.copyWith(match: matches[d.payment.id]),
      ],
      paidThisMonth: <DuePayment>[
        for (final DuePayment d in month)
          if (d.due.isPaid) d,
      ],
      all: _byNextDate(timelines, today),
      archived: archived,
      monthTotalMinor: _sum(month),
      monthLeftMinor: _sum(unpaid),
      monthDueCount: month.length,
      monthPaidCount: month.length - unpaid.length,
    );
  }
}

/// «Скоро»: у каждого платежа — текущий неоплаченный (просроченный или
/// ближайший), если он до конца месяца или в ближайшую неделю; по дате.
List<DuePayment> soonDues(List<PaymentTimeline> timelines, DateTime today) {
  final DateTime monthEnd = CalendarMonth.of(today).end;
  final DateTime weekAhead = DateTime(today.year, today.month, today.day + 8);
  final DateTime until = weekAhead.isAfter(monthEnd) ? weekAhead : monthEnd;
  return <DuePayment>[
    for (final PaymentTimeline t in timelines)
      if (t.currentDue(today) case final PaymentDue due
          when due.date.isBefore(until))
        DuePayment(timeline: t, due: due),
  ]..sort(_byDate);
}

/// Числа месяца [month], в которые есть платёж по графику.
Set<int> plannedDays(List<PaymentTimeline> timelines, CalendarMonth month) =>
    <int>{
      for (final PaymentTimeline t in timelines)
        for (final PaymentDue due in t.duesBetween(month.start, month.end))
          due.date.day,
    };

/// Платежи по графику в день [day] (время не важно).
List<DuePayment> duesOn(List<PaymentTimeline> timelines, DateTime day) {
  final DateTime from = DateTime(day.year, day.month, day.day);
  final DateTime to = DateTime(day.year, day.month, day.day + 1);
  return <DuePayment>[
    for (final PaymentTimeline t in timelines)
      for (final PaymentDue due in t.duesBetween(from, to))
        DuePayment(timeline: t, due: due),
  ];
}

/// Платежи этого месяца и просроченный текущий из прошлых — по дате.
List<DuePayment> _monthDues(List<PaymentTimeline> timelines, DateTime today) {
  final CalendarMonth month = CalendarMonth.of(today);
  return <DuePayment>[
    for (final PaymentTimeline t in timelines) ...<DuePayment>[
      if (t.currentDue(today) case final PaymentDue due
          when due.date.isBefore(month.start))
        DuePayment(timeline: t, due: due),
      for (final PaymentDue due in t.duesBetween(month.start, month.end))
        DuePayment(timeline: t, due: due),
    ],
  ]..sort(_byDate);
}

/// Все платежи по дате текущего; погашенные — в конце.
List<PaymentTimeline> _byNextDate(
  List<PaymentTimeline> timelines,
  DateTime today,
) {
  final Map<int, DateTime?> next = <int, DateTime?>{
    for (final PaymentTimeline t in timelines)
      t.payment.id: t.currentDue(today)?.date,
  };
  return <PaymentTimeline>[...timelines]..sort((a, b) {
    final DateTime? x = next[a.payment.id];
    final DateTime? y = next[b.payment.id];
    if (x == null || y == null) return x == null ? (y == null ? 0 : 1) : -1;
    return x.compareTo(y);
  });
}

int _byDate(DuePayment a, DuePayment b) => a.due.date.compareTo(b.due.date);

int _sum(List<DuePayment> dues) =>
    dues.fold(0, (int sum, DuePayment d) => sum + d.payment.amountMinor);
