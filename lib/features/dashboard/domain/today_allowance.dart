import 'package:freezed_annotation/freezed_annotation.dart';

import 'daily_spend.dart';

part 'today_allowance.freezed.dart';

/// Из чего считается «можно потратить сегодня».
enum AllowanceSource {
  /// Сумма месячных лимитов бюджетов.
  budgets,

  /// Доход месяца (бюджетов нет).
  income,

  /// Ни бюджетов, ни дохода — считать не из чего.
  none,
}

/// «Можно потратить сегодня»: что осталось от лимитов бюджетов (или дохода)
/// после трат до вчера включительно, поровну на оставшиеся дни, минус траты
/// сегодня.
@freezed
abstract class TodayAllowance with _$TodayAllowance {
  const TodayAllowance._();

  const factory TodayAllowance({
    required AllowanceSource source,

    /// Можно на сегодня всего («из N ₸»), не меньше нуля.
    required int dailyMinor,
    required int spentTodayMinor,
  }) = _TodayAllowance;

  factory TodayAllowance.of({
    required DailySpend daily,
    required int budgetsMinor,
    required int incomeMinor,
  }) {
    final (AllowanceSource source, int base) = budgetsMinor > 0
        ? (AllowanceSource.budgets, budgetsMinor)
        : incomeMinor > 0
        ? (AllowanceSource.income, incomeMinor)
        : (AllowanceSource.none, 0);
    final int free = base - daily.spentBeforeTodayMinor;
    return TodayAllowance(
      source: source,
      dailyMinor: free <= 0 ? 0 : free ~/ daily.daysLeft,
      spentTodayMinor: daily.spentTodayMinor,
    );
  }

  /// Можно потратить сегодня ещё; меньше нуля — перерасход.
  int get leftMinor => dailyMinor - spentTodayMinor;

  bool get isOver => leftMinor < 0;

  /// Заполнение кольца: доля, что ещё можно потратить, 0…1.
  double get share =>
      dailyMinor <= 0 ? 0 : (leftMinor / dailyMinor).clamp(0, 1);
}
