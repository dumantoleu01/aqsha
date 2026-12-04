import 'package:freezed_annotation/freezed_annotation.dart';

import '../../budgets/domain/budget_progress.dart';
import 'category_fill.dart';
import 'daily_spend.dart';
import 'month_left.dart';
import 'month_limits.dart';
import 'month_pace.dart';
import 'period_summary.dart';
import 'today_allowance.dart';

part 'month_overview.freezed.dart';

/// Текущий месяц для фирменных блоков дашборда: темп, траты по дням,
/// остаток, «можно сегодня» и заполнение категорий.
@freezed
abstract class MonthOverview with _$MonthOverview {
  const factory MonthOverview({
    /// Сегодня (с временем — для приветствия).
    required DateTime today,

    /// Расходы месяца.
    required int spentMinor,
    required DailySpend daily,
    required MonthPace pace,
    required MonthLeft left,
    required TodayAllowance allowance,
    required List<CategoryFill> fills,
  }) = _MonthOverview;

  /// Из сводки месяца [month], расходов прошлого месяца и бюджетов
  /// (лимиты приводятся к месяцу). Темп и «можно сегодня» — от общего
  /// бюджета месяца, а без него — от суммы бюджетов категорий.
  factory MonthOverview.build({
    required DateTime today,
    required PeriodSummary month,
    required int previousMonthExpenseMinor,
    required List<BudgetProgress> budgets,
  }) {
    final DailySpend daily = DailySpend.fromDates(
      month.expenseByDate,
      today: today,
    );
    final Map<int, int> limits = monthlyLimitsByCategory(
      budgets,
      daysInMonth: daily.daysInMonth,
    );
    final int budgetsMinor = monthBudgetMinor(
      budgets,
      daysInMonth: daily.daysInMonth,
    );
    return MonthOverview(
      today: today,
      spentMinor: month.expenseMinor,
      daily: daily,
      pace: MonthPace.of(
        daily: daily,
        targetMinor: paceTargetMinor(
          budgetsMinor: budgetsMinor,
          previousMonthExpenseMinor: previousMonthExpenseMinor,
        ),
      ),
      left: MonthLeft(
        incomeMinor: month.incomeMinor,
        expenseMinor: month.expenseMinor,
        daysLeft: daily.daysLeft,
      ),
      allowance: TodayAllowance.of(
        daily: daily,
        budgetsMinor: budgetsMinor,
        incomeMinor: month.incomeMinor,
      ),
      fills: topCategoryFills(
        spending: month.expenseByCategory,
        monthlyLimits: limits,
        totalExpenseMinor: month.expenseMinor,
      ),
    );
  }
}
