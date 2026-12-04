import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/payments/domain/payment_schedule.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ежемесячно', () {
    test('ближайшее 20-е с даты начала, включая сам день', () {
      const PaymentSchedule s = PaymentSchedule.monthly(20);
      expect(
        s.firstOnOrAfter(DateTime(2026, 12, 12, 15)),
        DateTime(2026, 12, 20),
      );
      expect(s.firstOnOrAfter(DateTime(2026, 12, 20)), DateTime(2026, 12, 20));
      expect(s.firstOnOrAfter(DateTime(2026, 12, 21)), DateTime(2027, 1, 20));
    });

    test('31-е в коротком месяце — последний день, потом снова 31-е', () {
      const PaymentSchedule s = PaymentSchedule.monthly(31);
      expect(
        s.occurrencesFrom(DateTime(2027, 1, 31)).take(4).toList(),
        <DateTime>[
          DateTime(2027, 1, 31),
          DateTime(2027, 2, 28),
          DateTime(2027, 3, 31),
          DateTime(2027, 4, 30),
        ],
      );
    });

    test('30-е в високосном феврале — 29-е', () {
      const PaymentSchedule s = PaymentSchedule.monthly(30);
      expect(s.firstOnOrAfter(DateTime(2028, 2, 1)), DateTime(2028, 2, 29));
    });

    test('период — год и месяц', () {
      expect(
        const PaymentSchedule.monthly(9).periodOf(DateTime(2026, 12, 9)),
        '2026-12',
      );
    });
  });

  group('еженедельно', () {
    test('ближайший понедельник и дальше через неделю', () {
      const PaymentSchedule s = PaymentSchedule.weekly(DateTime.monday);
      // 2 декабря 2026 — среда.
      expect(
        s.occurrencesFrom(DateTime(2026, 12, 2)).take(3).toList(),
        <DateTime>[
          DateTime(2026, 12, 7),
          DateTime(2026, 12, 14),
          DateTime(2026, 12, 21),
        ],
      );
      expect(s.firstOnOrAfter(DateTime(2026, 12, 7)), DateTime(2026, 12, 7));
    });

    test('период — дата', () {
      expect(
        const PaymentSchedule.weekly(1).periodOf(DateTime(2026, 12, 7)),
        '2026-12-07',
      );
    });
  });

  group('ежегодно', () {
    test('5 марта: в этом году прошло — в следующем', () {
      const PaymentSchedule s = PaymentSchedule.yearly(month: 3, day: 5);
      expect(s.firstOnOrAfter(DateTime(2026, 12, 4)), DateTime(2027, 3, 5));
      expect(s.firstOnOrAfter(DateTime(2027, 3, 5)), DateTime(2027, 3, 5));
    });

    test('29 февраля — 28-го в невисокосный год', () {
      const PaymentSchedule s = PaymentSchedule.yearly(month: 2, day: 29);
      expect(
        s.occurrencesFrom(DateTime(2027, 1, 1)).take(3).toList(),
        <DateTime>[
          DateTime(2027, 2, 28),
          DateTime(2028, 2, 29),
          DateTime(2029, 2, 28),
        ],
      );
    });

    test('период — год', () {
      expect(
        const PaymentSchedule.yearly(
          month: 3,
          day: 5,
        ).periodOf(DateTime(2027, 3, 5)),
        '2027',
      );
    });
  });

  test('частота и числа — как в БД', () {
    const PaymentSchedule s = PaymentSchedule.yearly(month: 3, day: 5);
    expect(s.frequency, PaymentFrequency.yearly);
    expect((s.day, s.month), (5, 3));
  });
}
