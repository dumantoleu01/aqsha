import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/payments/domain/due_status.dart';
import 'package:aqsha/features/payments/domain/payment_due.dart';
import 'package:aqsha/features/payments/domain/payment_mark.dart';
import 'package:aqsha/features/payments/domain/payment_schedule.dart';
import 'package:aqsha/features/payments/domain/payment_timeline.dart';
import 'package:aqsha/features/payments/domain/recurring_payment.dart';
import 'package:flutter_test/flutter_test.dart';

RecurringPayment payment({
  int id = 1,
  PaymentSchedule schedule = const PaymentSchedule.monthly(20),
  DateTime? start,
  int? total,
  int paidBefore = 0,
  int amount = 4165000,
}) => RecurringPayment(
  id: id,
  name: 'Kaspi рассрочка',
  kind: PaymentKind.installment,
  amountMinor: amount,
  accountId: 1,
  schedule: schedule,
  startDate: start ?? DateTime(2026, 11, 1),
  totalCount: total,
  paidBeforeCount: paidBefore,
);

PaymentMark mark(String period, {int paymentId = 1, int? tx}) => PaymentMark(
  id: period.hashCode,
  paymentId: paymentId,
  period: period,
  transactionId: tx,
  paidAt: DateTime(2026, 12, 1),
);

final DateTime today = DateTime(2026, 12, 12, 15, 30);

void main() {
  group('даты и номера', () {
    test('рассрочка: с даты начала, номера после уже оплаченных', () {
      final PaymentTimeline t = PaymentTimeline(
        payment: payment(
          total: 12,
          paidBefore: 6,
          start: DateTime(2026, 12, 1),
        ),
        marks: const <PaymentMark>[],
      );
      final List<PaymentDue> dues = t.dues.toList();
      expect(dues, hasLength(6));
      expect(dues.first.date, DateTime(2026, 12, 20));
      expect(dues.first.number, 7);
      expect(dues.last.date, DateTime(2027, 5, 20));
      expect(dues.last.number, 12);
      expect(t.lastDueDate, DateTime(2027, 5, 20));
    });

    test('без числа платежей — бесконечно, номера нет', () {
      final PaymentTimeline t = PaymentTimeline(
        payment: payment(),
        marks: const <PaymentMark>[],
      );
      expect(t.dues.take(30).length, 30);
      expect(t.dues.first.number, isNull);
      expect(t.lastDueDate, isNull);
    });

    test('отметка привязывается по периоду', () {
      final PaymentTimeline t = PaymentTimeline(
        payment: payment(),
        marks: <PaymentMark>[mark('2026-11', tx: 5)],
      );
      expect(t.dues.first.isPaid, isTrue);
      expect(t.dues.first.mark?.transactionId, 5);
      expect(t.dues.elementAt(1).isPaid, isFalse);
    });
  });

  group('текущий платёж', () {
    test('прошлый не оплачен — он и просрочен', () {
      final PaymentTimeline t = PaymentTimeline(
        payment: payment(schedule: const PaymentSchedule.monthly(9)),
        marks: const <PaymentMark>[],
      );
      expect(t.currentDue(today)?.date, DateTime(2026, 12, 9));
      expect(
        DueStatus.of(t.currentDue(today)!, today),
        const DueStatus.overdue(3),
      );
    });

    test('старые неоплаченные забываются — просрочен только последний', () {
      final PaymentTimeline t = PaymentTimeline(
        payment: payment(
          schedule: const PaymentSchedule.monthly(9),
          start: DateTime(2026, 6, 1),
        ),
        marks: const <PaymentMark>[],
      );
      expect(t.currentDue(today)?.date, DateTime(2026, 12, 9));
    });

    test('прошлый оплачен — ближайший будущий', () {
      final PaymentTimeline t = PaymentTimeline(
        payment: payment(schedule: const PaymentSchedule.monthly(10)),
        marks: <PaymentMark>[mark('2026-11'), mark('2026-12')],
      );
      expect(t.currentDue(today)?.date, DateTime(2027, 1, 10));
    });

    test('оплачен заранее — следующий после оплаченного', () {
      final PaymentTimeline t = PaymentTimeline(
        payment: payment(),
        marks: <PaymentMark>[mark('2026-11'), mark('2026-12')],
      );
      expect(t.currentDue(today)?.date, DateTime(2027, 1, 20));
    });

    test('рассрочка погашена — текущего нет', () {
      final PaymentTimeline t = PaymentTimeline(
        payment: payment(total: 2, paidBefore: 1, start: DateTime(2026, 12, 1)),
        marks: <PaymentMark>[mark('2026-12')],
      );
      expect(t.currentDue(today), isNull);
      expect(t.isFinished, isTrue);
    });
  });

  group('статус', () {
    PaymentDue due(DateTime date, {bool paid = false}) => PaymentDue(
      paymentId: 1,
      date: date,
      period: '',
      mark: paid ? mark('x') : null,
    );

    test('сегодня, через N дней, оплачено', () {
      expect(
        DueStatus.of(due(DateTime(2026, 12, 12)), today),
        const DueStatus.today(),
      );
      expect(
        DueStatus.of(due(DateTime(2026, 12, 20)), today),
        const DueStatus.inDays(8),
      );
      expect(
        DueStatus.of(due(DateTime(2026, 12, 10), paid: true), today),
        const DueStatus.paid(),
      );
    });
  });

  group('остаток рассрочки', () {
    test('оплачено = до учёта + отметки; осталось — платежами и суммой', () {
      final PaymentTimeline t = PaymentTimeline(
        payment: payment(
          total: 12,
          paidBefore: 5,
          start: DateTime(2026, 11, 1),
        ),
        marks: <PaymentMark>[mark('2026-11')],
      );
      expect(t.paidCount, 6);
      expect(t.remainingCount, 6);
      expect(t.remainingMinor, 6 * 4165000);
      expect(t.isFinished, isFalse);
    });

    test('без числа платежей остатка нет', () {
      final PaymentTimeline t = PaymentTimeline(
        payment: payment(),
        marks: const <PaymentMark>[],
      );
      expect(t.remainingCount, isNull);
      expect(t.remainingMinor, isNull);
    });
  });

  group('upcomingUntil', () {
    test('просроченный + неоплаченные до даты, без оплаченных', () {
      final PaymentTimeline weekly = PaymentTimeline(
        payment: payment(
          schedule: const PaymentSchedule.weekly(DateTime.monday),
        ),
        marks: <PaymentMark>[mark('2026-12-14')],
      );
      // Понедельники: 7 (просрочен), 14 (оплачен), 21; 28 — уже не до 28-го.
      expect(
        weekly
            .upcomingUntil(today, DateTime(2026, 12, 28))
            .map((PaymentDue d) => d.date),
        <DateTime>[DateTime(2026, 12, 7), DateTime(2026, 12, 21)],
      );
    });

    test('рассрочка не выходит за последний платёж', () {
      final PaymentTimeline t = PaymentTimeline(
        payment: payment(total: 1, start: DateTime(2026, 12, 1)),
        marks: const <PaymentMark>[],
      );
      expect(t.upcomingUntil(today, DateTime(2027, 6, 1)), hasLength(1));
    });
  });
}
