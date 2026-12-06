import 'package:freezed_annotation/freezed_annotation.dart';

import 'daily_spend.dart';

part 'month_pace.freezed.dart';

/// Куда должен прийти темп к концу месяца: сумма месячных лимитов бюджетов,
/// без бюджетов — расходы прошлого месяца, без них — темпа нет (`null`).
int? paceTargetMinor({
  required int budgetsMinor,
  required int previousMonthExpenseMinor,
}) {
  if (budgetsMinor > 0) return budgetsMinor;
  if (previousMonthExpenseMinor > 0) return previousMonthExpenseMinor;
  return null;
}

/// Темп месяца: накопленные расходы до сегодня против ровной линии от нуля
/// до [targetMinor] в последний день.
@freezed
abstract class MonthPace with _$MonthPace {
  const MonthPace._();

  const factory MonthPace({
    /// Расходы на конец дня: `[0]` — начало месяца (ноль), `[d]` — после
    /// d-го числа; до сегодня включительно.
    required List<int> cumulativeMinor,
    required int daysInMonth,

    /// Траты к концу месяца по темпу; `null` — линии темпа нет.
    int? targetMinor,
  }) = _MonthPace;

  factory MonthPace.of({required DailySpend daily, int? targetMinor}) {
    final List<int> cumulative = <int>[0];
    for (final int day in daily.byDayMinor.take(daily.today)) {
      cumulative.add(cumulative.last + day);
    }
    return MonthPace(
      cumulativeMinor: cumulative,
      daysInMonth: daily.daysInMonth,
      targetMinor: targetMinor,
    );
  }

  /// Сегодняшнее число.
  int get today => cumulativeMinor.length - 1;

  /// Потрачено с начала месяца по сегодня.
  int get spentMinor => cumulativeMinor.last;

  /// Темп на конец дня [day] (0 — начало месяца); `null` — темпа нет.
  int? paceAtMinor(int day) {
    final int? target = targetMinor;
    return target == null ? null : target * day ~/ daysInMonth;
  }

  int? get paceTodayMinor => paceAtMinor(today);

  /// Траты минус темп на сегодня: меньше нуля — тратим медленнее темпа,
  /// больше — быстрее; `null` — темпа нет.
  int? get deltaMinor {
    final int? pace = paceTodayMinor;
    return pace == null ? null : spentMinor - pace;
  }

  /// [deltaMinor] в процентах от темпа на сегодня (−12 — на 12 % медленнее
  /// темпа); `null` — темпа нет или он ещё ноль.
  int? get deltaPercent {
    final int? pace = paceTodayMinor;
    if (pace == null || pace <= 0) return null;
    return ((spentMinor - pace) * 100 / pace).round();
  }
}
