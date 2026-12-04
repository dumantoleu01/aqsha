import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/budgets/domain/budget_progress.dart';
import 'package:aqsha/features/dashboard/domain/month_limits.dart';
import 'package:flutter_test/flutter_test.dart';

BudgetProgress _budget(int categoryId, BudgetPeriod period, int limitMinor) =>
    BudgetProgress(
      id: categoryId * 10 + period.index,
      categoryId: categoryId,
      period: period,
      limitMinor: limitMinor,
      spentMinor: 0,
    );

/// Общий бюджет месяца — без категории.
BudgetProgress _overall(int limitMinor) => BudgetProgress(
  id: 99,
  period: BudgetPeriod.month,
  limitMinor: limitMinor,
  spentMinor: 0,
);

void main() {
  group('daysInMonth / daysLeftInMonth', () {
    test('число дней: декабрь, февраль обычного и високосного года', () {
      expect(daysInMonth(DateTime(2026, 12, 4)), 31);
      expect(daysInMonth(DateTime(2026, 2, 10)), 28);
      expect(daysInMonth(DateTime(2028, 2, 10)), 29);
      expect(daysInMonth(DateTime(2026, 11, 30)), 30);
    });

    test('дней до конца месяца — включая сегодня', () {
      expect(daysLeftInMonth(DateTime(2026, 12, 4)), 28);
      expect(daysLeftInMonth(DateTime(2026, 12, 31)), 1);
      expect(daysLeftInMonth(DateTime(2026, 12, 1)), 31);
    });
  });

  group('monthlyLimitsByCategory', () {
    test('месячный лимит — как есть, недельный — ×(дней/7)', () {
      final Map<int, int> limits = monthlyLimitsByCategory(<BudgetProgress>[
        _budget(1, BudgetPeriod.month, 8000000),
        _budget(2, BudgetPeriod.week, 700000),
      ], daysInMonth: 31);
      // 7 000 ₸ в неделю × 31/7 = 31 000 ₸.
      expect(limits, <int, int>{1: 8000000, 2: 3100000});
    });

    test('недельный в 30-дневном месяце округляется вниз до тиына', () {
      final Map<int, int> limits = monthlyLimitsByCategory(<BudgetProgress>[
        _budget(5, BudgetPeriod.week, 1000),
      ], daysInMonth: 30);
      // 1000 × 30 / 7 = 4285,7… → 4285.
      expect(limits, <int, int>{5: 4285});
    });

    test('несколько бюджетов одной категории складываются', () {
      final Map<int, int> limits = monthlyLimitsByCategory(<BudgetProgress>[
        _budget(1, BudgetPeriod.month, 5000),
        _budget(1, BudgetPeriod.week, 700),
      ], daysInMonth: 28);
      expect(limits, <int, int>{1: 5000 + 2800});
    });

    test('без бюджетов — пусто', () {
      expect(
        monthlyLimitsByCategory(const <BudgetProgress>[], daysInMonth: 31),
        isEmpty,
      );
    });
  });

  group('monthBudgetMinor', () {
    test('общий бюджет задан — берётся он, категории не складываются', () {
      expect(
        monthBudgetMinor(<BudgetProgress>[
          _budget(1, BudgetPeriod.month, 8000000),
          _overall(30000000),
        ], daysInMonth: 31),
        30000000,
      );
    });

    test('общего нет — сумма месячных лимитов категорий', () {
      expect(
        monthBudgetMinor(<BudgetProgress>[
          _budget(1, BudgetPeriod.month, 8000000),
          _budget(2, BudgetPeriod.week, 700000),
        ], daysInMonth: 31),
        8000000 + 3100000,
      );
    });

    test('без бюджетов — ноль', () {
      expect(monthBudgetMinor(const <BudgetProgress>[], daysInMonth: 31), 0);
    });
  });

  test('лимиты по категориям — без общего бюджета', () {
    expect(
      monthlyLimitsByCategory(<BudgetProgress>[
        _budget(1, BudgetPeriod.month, 5000),
        _overall(30000000),
      ], daysInMonth: 31),
      <int, int>{1: 5000},
    );
  });
}
