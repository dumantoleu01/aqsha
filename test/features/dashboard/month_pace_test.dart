import 'package:aqsha/features/dashboard/domain/daily_spend.dart';
import 'package:aqsha/features/dashboard/domain/month_pace.dart';
import 'package:flutter_test/flutter_test.dart';

/// Декабрь (31 день), сегодня 4-е.
DailySpend _december(List<int> firstDays) => DailySpend(
  byDayMinor: <int>[
    ...firstDays,
    ...List<int>.filled(31 - firstDays.length, 0),
  ],
  today: 4,
);

void main() {
  group('накопленные траты', () {
    test('с нуля на начало месяца до конца сегодняшнего дня', () {
      final MonthPace pace = MonthPace.of(
        daily: _december(<int>[100, 200, 0, 300, 9999]),
      );
      expect(pace.cumulativeMinor, <int>[0, 100, 300, 300, 600]);
      expect(pace.spentMinor, 600);
      expect(pace.today, 4);
      expect(pace.daysInMonth, 31);
    });
  });

  group('темп на сегодня', () {
    test('ниже темпа: разница отрицательная', () {
      final MonthPace pace = MonthPace.of(
        daily: _december(<int>[100, 200, 0, 300]),
        targetMinor: 31000,
      );
      // 31 000 × 4 / 31 = 4 000.
      expect(pace.paceTodayMinor, 4000);
      expect(pace.deltaMinor, 600 - 4000);
    });

    test('выше темпа: разница положительная', () {
      final MonthPace pace = MonthPace.of(
        daily: _december(<int>[3000, 0, 2000, 500]),
        targetMinor: 31000,
      );
      expect(pace.deltaMinor, 5500 - 4000);
    });

    test('темп на конец любого дня — доля цели, вниз до тиына', () {
      final MonthPace pace = MonthPace.of(
        daily: _december(<int>[0]),
        targetMinor: 1000,
      );
      expect(pace.paceAtMinor(0), 0);
      expect(pace.paceAtMinor(10), 322); // 1000 × 10 / 31 = 322,5…
      expect(pace.paceAtMinor(31), 1000);
    });

    test('разница в процентах от темпа на сегодня, округлённая', () {
      final MonthPace below = MonthPace.of(
        daily: _december(<int>[100, 200, 0, 300]),
        targetMinor: 31000,
      );
      // (600 − 4 000) / 4 000 = −85 %.
      expect(below.deltaPercent, -85);
      final MonthPace above = MonthPace.of(
        daily: _december(<int>[3000, 0, 2000, 500]),
        targetMinor: 31000,
      );
      expect(above.deltaPercent, 38); // 1 500 / 4 000 = 37,5 %
    });

    test('процента нет без цели и в начале месяца, когда темп ещё ноль', () {
      expect(MonthPace.of(daily: _december(<int>[100])).deltaPercent, isNull);
      final MonthPace zero = MonthPace.of(
        daily: DailySpend(byDayMinor: List<int>.filled(31, 0), today: 1),
        targetMinor: 20,
      );
      expect(zero.paceTodayMinor, 0);
      expect(zero.deltaPercent, isNull);
    });

    test('без цели — ни темпа, ни разницы', () {
      final MonthPace pace = MonthPace.of(daily: _december(<int>[100]));
      expect(pace.targetMinor, isNull);
      expect(pace.paceTodayMinor, isNull);
      expect(pace.deltaMinor, isNull);
    });
  });

  group('paceTargetMinor', () {
    test('есть бюджеты — их сумма', () {
      expect(
        paceTargetMinor(budgetsMinor: 50000, previousMonthExpenseMinor: 90000),
        50000,
      );
    });

    test('нет бюджетов — расходы прошлого месяца', () {
      expect(
        paceTargetMinor(budgetsMinor: 0, previousMonthExpenseMinor: 90000),
        90000,
      );
    });

    test('нет ни бюджетов, ни прошлого месяца — без темпа', () {
      expect(
        paceTargetMinor(budgetsMinor: 0, previousMonthExpenseMinor: 0),
        isNull,
      );
    });
  });
}
