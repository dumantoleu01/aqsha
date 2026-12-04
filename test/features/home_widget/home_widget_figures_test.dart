import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/budgets/domain/budget_progress.dart';
import 'package:aqsha/features/dashboard/domain/period_summary.dart';
import 'package:aqsha/features/home_widget/domain/home_widget_figures.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final DateTime today = DateTime(2026, 12, 17, 14);
  final PeriodSummary december = PeriodSummary(
    incomeMinor: 45000000,
    expenseMinor: 18640000,
    expenseByDate: <DateTime, int>{
      DateTime(2026, 12, 1): 17976000,
      DateTime(2026, 12, 17): 664000,
    },
  );

  test('общий бюджет: потрачено, осталось, ≈ в день, сегодня из ≈', () {
    final HomeWidgetFigures f = HomeWidgetFigures.of(
      today: today,
      month: december,
      budgets: const <BudgetProgress>[
        BudgetProgress(
          id: 1,
          period: BudgetPeriod.month,
          limitMinor: 30000000,
          spentMinor: 18640000,
        ),
      ],
    );
    expect(f.date, DateTime(2026, 12, 17));
    expect(f.day, 17);
    expect(f.daysInMonth, 31);
    expect(f.spentTodayMinor, 664000);
    // (300 000 − 179 760 до вчера) / 15 дней.
    expect(f.allowanceMinor, 801600);
    // Завтра: (300 000 − 186 400) / 14 дней.
    expect(f.tomorrowAllowanceMinor, 811428);
    expect(f.monthSpentMinor, 18640000);
    expect(f.budgetLimitMinor, 30000000);
    expect(f.remainingMinor, 11360000);
    expect(f.perDayMinor, 757333);
    expect(f.paceShare, closeTo(17 / 31, 1e-9));
  });

  test('без общего бюджета: «можно сегодня» — от дохода, «осталось» нет', () {
    final HomeWidgetFigures f = HomeWidgetFigures.of(
      today: today,
      month: december,
      budgets: const <BudgetProgress>[],
    );
    expect(f.budgetLimitMinor, isNull);
    expect(f.remainingMinor, isNull);
    expect(f.perDayMinor, isNull);
    expect(f.averagePerDayMinor, 18640000 ~/ 17);
    expect(f.allowanceMinor, (45000000 - 17976000) ~/ 15);
  });

  test('ни бюджетов, ни дохода — «из ≈» не из чего считать', () {
    final HomeWidgetFigures f = HomeWidgetFigures.of(
      today: today,
      month: december.copyWith(incomeMinor: 0),
      budgets: const <BudgetProgress>[],
    );
    expect(f.allowanceMinor, isNull);
    expect(f.tomorrowAllowanceMinor, isNull);
  });

  test('последний день месяца — «завтра» уже другой месяц', () {
    final HomeWidgetFigures f = HomeWidgetFigures.of(
      today: DateTime(2026, 12, 31, 20),
      month: december,
      budgets: const <BudgetProgress>[],
    );
    expect(f.allowanceMinor, isNotNull);
    expect(f.tomorrowAllowanceMinor, isNull);
  });
}
