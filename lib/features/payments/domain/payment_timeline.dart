import 'package:freezed_annotation/freezed_annotation.dart';

import 'payment_due.dart';
import 'payment_mark.dart';
import 'recurring_payment.dart';

part 'payment_timeline.freezed.dart';

/// Платёж с его отметками: даты по графику, что оплачено, что сейчас
/// к оплате и сколько осталось по рассрочке.
///
/// Просроченным считается только последний прошедший неоплаченный платёж:
/// более старые без отметки «забываются», чтобы забытая подписка не копила
/// долг.
@freezed
abstract class PaymentTimeline with _$PaymentTimeline {
  const PaymentTimeline._();

  const factory PaymentTimeline({
    required RecurringPayment payment,

    /// Отметки этого платежа.
    required List<PaymentMark> marks,
  }) = _PaymentTimeline;

  /// Каждому платежу из [payments] — его отметки из [marks].
  static List<PaymentTimeline> all(
    List<RecurringPayment> payments,
    List<PaymentMark> marks,
  ) => <PaymentTimeline>[
    for (final RecurringPayment p in payments)
      PaymentTimeline(
        payment: p,
        marks: <PaymentMark>[
          for (final PaymentMark m in marks)
            if (m.paymentId == p.id) m,
        ],
      ),
  ];

  /// Платежи по графику с даты начала: у рассрочки — только неоплаченные до
  /// учёта (`totalCount − paidBeforeCount`), у бессрочного — без конца.
  Iterable<PaymentDue> get dues sync* {
    final Map<String, PaymentMark> byPeriod = <String, PaymentMark>{
      for (final PaymentMark m in marks) m.period: m,
    };
    final int? total = payment.totalCount;
    final int? count = total == null ? null : total - payment.paidBeforeCount;
    int k = 0;
    for (final DateTime date in payment.schedule.occurrencesFrom(
      payment.startDate,
    )) {
      if (count != null && k >= count) return;
      final String period = payment.schedule.periodOf(date);
      yield PaymentDue(
        paymentId: payment.id,
        date: date,
        period: period,
        number: total == null ? null : payment.paidBeforeCount + k + 1,
        mark: byPeriod[period],
      );
      k++;
    }
  }

  /// Сейчас к оплате: последний прошедший платёж, если он не оплачен
  /// (просрочен), иначе ближайший неоплаченный с сегодня. Погашено —
  /// `null`.
  PaymentDue? currentDue(DateTime today) {
    final DateTime day = DateTime(today.year, today.month, today.day);
    PaymentDue? previous;
    for (final PaymentDue due in dues) {
      if (due.date.isBefore(day)) {
        previous = due;
        continue;
      }
      if (previous != null && !previous.isPaid) return previous;
      if (!due.isPaid) return due;
      previous = due;
    }
    return previous != null && !previous.isPaid ? previous : null;
  }

  /// Неоплаченные платежи до [until] (не включая): просроченный текущий и
  /// все с сегодня.
  List<PaymentDue> upcomingUntil(DateTime today, DateTime until) {
    final DateTime day = DateTime(today.year, today.month, today.day);
    final PaymentDue? current = currentDue(today);
    return <PaymentDue>[
      if (current != null && current.date.isBefore(day)) current,
      for (final PaymentDue due in dues.takeWhile(
        (PaymentDue d) => d.date.isBefore(until),
      ))
        if (!due.isPaid && !due.date.isBefore(day)) due,
    ];
  }

  /// Платежи с датой в `[from, to)`.
  List<PaymentDue> duesBetween(DateTime from, DateTime to) => <PaymentDue>[
    for (final PaymentDue due in dues.takeWhile(
      (PaymentDue d) => d.date.isBefore(to),
    ))
      if (!due.date.isBefore(from)) due,
  ];

  /// Оплачено всего: до учёта и отмеченные.
  int get paidCount => payment.paidBeforeCount + marks.length;

  /// Сколько платежей рассрочки осталось; бессрочный — `null`.
  int? get remainingCount {
    final int? total = payment.totalCount;
    if (total == null) return null;
    final int left = total - paidCount;
    return left < 0 ? 0 : left;
  }

  /// Остаток рассрочки в тиынах; бессрочный — `null`.
  int? get remainingMinor => switch (remainingCount) {
    null => null,
    final int left => left * payment.amountMinor,
  };

  /// Рассрочка погашена.
  bool get isFinished => remainingCount == 0;

  /// Дата последнего платежа рассрочки; бессрочный — `null`.
  DateTime? get lastDueDate =>
      payment.totalCount == null ? null : dues.lastOrNull?.date;
}
