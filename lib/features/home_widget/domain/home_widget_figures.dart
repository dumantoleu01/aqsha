import 'package:freezed_annotation/freezed_annotation.dart';

import '../../budgets/domain/budget_progress.dart';
import '../../budgets/domain/month_budget_status.dart';
import '../../dashboard/domain/daily_spend.dart';
import '../../dashboard/domain/month_limits.dart'
    show monthBudgetMinor, monthlyLimitMinor;
import '../../dashboard/domain/period_summary.dart';
import '../../dashboard/domain/today_allowance.dart';

part 'home_widget_figures.freezed.dart';

/// Цифры виджетов на рабочем столе: «Сегодня: потрачено N из ≈ M» и
/// «Месяц: потрачено / осталось, ≈ N в день». «Можно сегодня» — как на
/// главной ([TodayAllowance]); «осталось» — только с общим бюджетом месяца.
@freezed
abstract class HomeWidgetFigures with _$HomeWidgetFigures {
  const HomeWidgetFigures._();

  const factory HomeWidgetFigures({
    /// «Сегодня» снимка (полночь): назавтра виджет покажет 0, а не
    /// вчерашнюю сумму.
    required DateTime date,
    required int day,
    required int daysInMonth,
    required int spentTodayMinor,

    /// Можно потратить сегодня всего; `null` — ни бюджетов, ни дохода.
    int? allowanceMinor,

    /// То же на завтра, если сегодня больше не тратить; `null` — завтра
    /// уже другой месяц или считать не из чего.
    int? tomorrowAllowanceMinor,
    required int monthSpentMinor,

    /// Общий бюджет месяца; `null` — не задан.
    int? budgetLimitMinor,
  }) = _HomeWidgetFigures;

  factory HomeWidgetFigures.of({
    required DateTime today,
    required PeriodSummary month,
    required List<BudgetProgress> budgets,
  }) {
    final DailySpend daily = DailySpend.fromDates(
      month.expenseByDate,
      today: today,
    );
    final int budgetsMinor = monthBudgetMinor(
      budgets,
      daysInMonth: daily.daysInMonth,
    );
    final TodayAllowance allowance = TodayAllowance.of(
      daily: daily,
      budgetsMinor: budgetsMinor,
      incomeMinor: month.incomeMinor,
    );
    final bool counted = allowance.source != AllowanceSource.none;
    final int base = budgetsMinor > 0 ? budgetsMinor : month.incomeMinor;
    final int daysAfterToday = daily.daysLeft - 1;
    final int freeTomorrow =
        base - daily.spentBeforeTodayMinor - daily.spentTodayMinor;
    final BudgetProgress? overall = budgets
        .where((BudgetProgress b) => b.isOverall)
        .firstOrNull;
    return HomeWidgetFigures(
      date: DateTime(today.year, today.month, today.day),
      day: today.day,
      daysInMonth: daily.daysInMonth,
      spentTodayMinor: daily.spentTodayMinor,
      allowanceMinor: counted ? allowance.dailyMinor : null,
      tomorrowAllowanceMinor: counted && daysAfterToday > 0
          ? (freeTomorrow <= 0 ? 0 : freeTomorrow ~/ daysAfterToday)
          : null,
      monthSpentMinor: month.expenseMinor,
      budgetLimitMinor: overall == null
          ? null
          : monthlyLimitMinor(
              overall.period,
              overall.limitMinor,
              daysInMonth: daily.daysInMonth,
            ),
    );
  }

  MonthBudgetStatus? get _budget {
    final int? limit = budgetLimitMinor;
    if (limit == null) return null;
    return MonthBudgetStatus(
      limitMinor: limit,
      spentMinor: monthSpentMinor,
      day: day,
      daysInMonth: daysInMonth,
    );
  }

  /// Осталось от общего бюджета; меньше нуля — перерасход.
  int? get remainingMinor => _budget?.remainingMinor;

  /// Остаток бюджета поровну на оставшиеся дни.
  int? get perDayMinor => _budget?.perDayMinor;

  /// Доля потраченного от бюджета, 0…1.
  double? get budgetShare => _budget?.share;

  /// В среднем в день с начала месяца.
  int get averagePerDayMinor => monthSpentMinor ~/ day;

  /// Доля прошедших дней месяца, 0…1 (риска темпа).
  double get paceShare => day / daysInMonth;
}
