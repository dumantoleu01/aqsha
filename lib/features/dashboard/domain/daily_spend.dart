import 'dart:math' as math;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'month_limits.dart' as calendar;

part 'daily_spend.freezed.dart';

/// Расходы по каждому дню месяца (для календаря трат и темпа).
@freezed
abstract class DailySpend with _$DailySpend {
  const DailySpend._();

  const factory DailySpend({
    /// Расход дня в тиынах: `[0]` — 1-е число; длина — дней в месяце.
    required List<int> byDayMinor,

    /// Сегодняшнее число (с 1).
    required int today,
  }) = _DailySpend;

  /// Месяц [today] из сумм по датам; даты других месяцев не берутся.
  factory DailySpend.fromDates(
    Map<DateTime, int> expenseByDate, {
    required DateTime today,
  }) {
    final List<int> days = List<int>.filled(calendar.daysInMonth(today), 0);
    expenseByDate.forEach((DateTime date, int minor) {
      if (date.year != today.year || date.month != today.month) return;
      days[date.day - 1] += minor;
    });
    return DailySpend(byDayMinor: days, today: today.day);
  }

  int get daysInMonth => byDayMinor.length;

  /// Дней до конца месяца, включая сегодня.
  int get daysLeft => daysInMonth - today + 1;

  /// Самый затратный день до сегодня включительно (будущее не в счёт).
  int get maxMinor => byDayMinor.take(today).fold(0, math.max);

  /// Траты с 1-го числа до вчера включительно.
  int get spentBeforeTodayMinor =>
      byDayMinor.take(today - 1).fold(0, (int a, int b) => a + b);

  int get spentTodayMinor => byDayMinor[today - 1];

  bool isFuture(int day) => day > today;

  /// Доля дня [day] (с 1) от самого затратного дня, 0…1; будущий — 0.
  double intensity(int day) {
    final int max = maxMinor;
    if (max == 0 || isFuture(day)) return 0;
    return byDayMinor[day - 1] / max;
  }
}
