import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/budgets/domain/budget_progress.dart';
import 'package:aqsha/features/dashboard/domain/category_fill.dart';
import 'package:aqsha/features/dashboard/domain/category_spending.dart';
import 'package:aqsha/features/dashboard/domain/month_overview.dart';
import 'package:aqsha/features/dashboard/domain/period_summary.dart';
import 'package:aqsha/features/dashboard/domain/today_allowance.dart';
import 'package:flutter_test/flutter_test.dart';

/// Декабрь 2026, сегодня 4-е: доход 100 000, расходы 1-го и 4-го.
final PeriodSummary _december = PeriodSummary(
  incomeMinor: 10000000,
  expenseMinor: 600000,
  expenseByCategory: const <CategorySpending>[
    CategorySpending(categoryId: 1, totalMinor: 400000),
    CategorySpending(categoryId: 2, totalMinor: 200000),
  ],
  expenseByDate: <DateTime, int>{
    DateTime(2026, 12, 1): 400000,
    DateTime(2026, 12, 4): 200000,
  },
);

BudgetProgress _budget(int categoryId, BudgetPeriod period, int limitMinor) =>
    BudgetProgress(
      id: categoryId,
      categoryId: categoryId,
      period: period,
      limitMinor: limitMinor,
      spentMinor: 0,
    );

void main() {
  final DateTime today = DateTime(2026, 12, 4, 14, 32);

  test('с бюджетами: темп и «можно сегодня» — от месячных лимитов', () {
    final MonthOverview o = MonthOverview.build(
      today: today,
      month: _december,
      previousMonthExpenseMinor: 9999999,
      budgets: <BudgetProgress>[
        _budget(1, BudgetPeriod.month, 2000000),
        _budget(2, BudgetPeriod.week, 700000), // ×31/7 = 3 100 000
      ],
    );
    expect(o.spentMinor, 600000);
    expect(o.pace.targetMinor, 5100000);
    expect(o.pace.spentMinor, 600000);
    expect(o.daily.today, 4);
    expect(o.allowance.source, AllowanceSource.budgets);
    // (5 100 000 − 400 000) / 28 = 167 857.
    expect(o.allowance.dailyMinor, 167857);
    expect(o.allowance.spentTodayMinor, 200000);
    expect(o.left.leftMinor, 9400000);
    expect(o.left.daysLeft, 28);
    expect(
      o.fills.map((CategoryFill f) => (f.category.categoryId, f.limitMinor)),
      <(int?, int?)>[(1, 2000000), (2, 3100000)],
    );
  });

  test('без бюджетов: темп — прошлый месяц, «можно сегодня» — от дохода', () {
    final MonthOverview o = MonthOverview.build(
      today: today,
      month: _december,
      previousMonthExpenseMinor: 3100000,
      budgets: const <BudgetProgress>[],
    );
    expect(o.pace.targetMinor, 3100000);
    expect(o.allowance.source, AllowanceSource.income);
    expect(o.fills.every((CategoryFill f) => !f.hasBudget), isTrue);
  });

  test('общий бюджет задан: темп и «можно сегодня» — от него', () {
    final MonthOverview o = MonthOverview.build(
      today: today,
      month: _december,
      previousMonthExpenseMinor: 9999999,
      budgets: <BudgetProgress>[
        _budget(1, BudgetPeriod.month, 2000000),
        const BudgetProgress(
          id: 7,
          period: BudgetPeriod.month,
          limitMinor: 3200000,
          spentMinor: 600000,
        ),
      ],
    );
    expect(o.pace.targetMinor, 3200000);
    expect(o.allowance.source, AllowanceSource.budgets);
    // (3 200 000 − 400 000) / 28 = 100 000.
    expect(o.allowance.dailyMinor, 100000);
    // Пузыри категорий — по-прежнему от лимитов категорий.
    expect(
      o.fills.map((CategoryFill f) => (f.category.categoryId, f.limitMinor)),
      <(int?, int?)>[(1, 2000000), (2, null)],
    );
  });
}
