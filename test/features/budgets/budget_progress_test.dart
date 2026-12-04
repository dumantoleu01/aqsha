import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/budgets/domain/budget_progress.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  BudgetProgress budget(BudgetPeriod period) => BudgetProgress(
    id: 1,
    categoryId: 2,
    period: period,
    limitMinor: 100,
    spentMinor: 0,
  );

  test('риска темпа месячного бюджета — доля прошедших дней месяца', () {
    expect(
      budget(BudgetPeriod.month).paceShare(DateTime(2026, 12, 17, 23)),
      closeTo(17 / 31, 1e-9),
    );
    expect(budget(BudgetPeriod.month).paceShare(DateTime(2028, 2, 29)), 1);
  });

  test('недельного — доля прошедших дней недели с понедельника', () {
    // 17 декабря 2026 — четверг.
    expect(
      budget(BudgetPeriod.week).paceShare(DateTime(2026, 12, 17)),
      closeTo(4 / 7, 1e-9),
    );
    expect(budget(BudgetPeriod.week).paceShare(DateTime(2026, 12, 20)), 1);
  });

  test('общий бюджет — без категории', () {
    expect(budget(BudgetPeriod.month).isOverall, isFalse);
    expect(
      const BudgetProgress(
        id: 9,
        period: BudgetPeriod.month,
        limitMinor: 1,
        spentMinor: 0,
      ).isOverall,
      isTrue,
    );
  });
}
