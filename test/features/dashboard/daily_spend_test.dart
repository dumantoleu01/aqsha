import 'package:aqsha/features/dashboard/domain/daily_spend.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('DailySpend.fromDates', () {
    test('раскладывает суммы по числам месяца, будущие дни — нули', () {
      final DailySpend d = DailySpend.fromDates(<DateTime, int>{
        DateTime(2026, 12, 1): 500,
        DateTime(2026, 12, 3): 1200,
      }, today: DateTime(2026, 12, 4, 14, 30));
      expect(d.byDayMinor, hasLength(31));
      expect(d.byDayMinor.take(5), <int>[500, 0, 1200, 0, 0]);
      expect(d.today, 4);
    });

    test('время в ключе не мешает, даты чужих месяцев не берутся', () {
      final DailySpend d = DailySpend.fromDates(<DateTime, int>{
        DateTime(2026, 11, 30): 999,
        DateTime(2026, 12, 2, 18, 5): 300,
        DateTime(2027, 1, 1): 777,
      }, today: DateTime(2026, 12, 2));
      expect(d.byDayMinor.reduce((int a, int b) => a + b), 300);
      expect(d.byDayMinor[1], 300);
    });
  });

  group('нормировка для календаря', () {
    final DailySpend d = DailySpend(
      byDayMinor: <int>[200, 0, 800, 400, 5000, ...List<int>.filled(26, 0)],
      today: 4,
    );

    test('максимум — только по дням до сегодня включительно', () {
      // 5000 у 5-го числа — будущее (дата из будущего), не в счёт.
      expect(d.maxMinor, 800);
    });

    test('интенсивность дня — доля от самого затратного дня', () {
      expect(d.intensity(3), 1.0);
      expect(d.intensity(4), 0.5);
      expect(d.intensity(1), 0.25);
      expect(d.intensity(2), 0.0);
      expect(d.intensity(5), 0.0); // будущий день не красится
    });

    test('будущие дни — после сегодня', () {
      expect(d.isFuture(4), isFalse);
      expect(d.isFuture(5), isTrue);
    });

    test('без трат интенсивность нулевая, без деления на ноль', () {
      final DailySpend empty = DailySpend(
        byDayMinor: List<int>.filled(30, 0),
        today: 10,
      );
      expect(empty.maxMinor, 0);
      expect(empty.intensity(3), 0.0);
    });
  });

  group('сегодня и до сегодня', () {
    final DailySpend d = DailySpend(
      byDayMinor: <int>[100, 200, 300, 400, 0, ...List<int>.filled(25, 0)],
      today: 4,
    );

    test('траты до вчера включительно и сегодня', () {
      expect(d.spentBeforeTodayMinor, 600);
      expect(d.spentTodayMinor, 400);
    });

    test('дней в месяце и до конца месяца с сегодня', () {
      expect(d.daysInMonth, 30);
      expect(d.daysLeft, 27);
    });

    test('1-го числа до сегодня ничего не потрачено', () {
      final DailySpend first = DailySpend(
        byDayMinor: <int>[700, ...List<int>.filled(30, 0)],
        today: 1,
      );
      expect(first.spentBeforeTodayMinor, 0);
      expect(first.spentTodayMinor, 700);
      expect(first.daysLeft, 31);
    });
  });
}
