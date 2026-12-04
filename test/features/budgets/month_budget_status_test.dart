import 'package:aqsha/features/budgets/domain/month_budget_status.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Макет C4: лимит 300 000 ₸, потрачено 186 400 ₸, сегодня 17 декабря.
  final MonthBudgetStatus dec = MonthBudgetStatus.of(
    limitMinor: 30000000,
    spentMinor: 18640000,
    today: DateTime(2026, 12, 17, 14, 32),
  );

  test('осталось и доля потраченного', () {
    expect(dec.remainingMinor, 11360000);
    expect(dec.isOver, isFalse);
    expect(dec.percentSpent, 62);
    expect(dec.share, closeTo(0.6213, 0.0001));
  });

  test('≈ в день — остаток на дни до конца месяца, включая сегодня', () {
    // 113 600 ₸ / 15 дней.
    expect(dec.daysLeft, 15);
    expect(dec.perDayMinor, 757333);
  });

  test('темп: ровная линия до лимита; траты быстрее темпа', () {
    // 300 000 × 17 / 31 = 164 516,12 ₸.
    expect(dec.paceMinor, 16451612);
    expect(dec.paceDeltaMinor, 2188388);
    expect(dec.paceShare, closeTo(17 / 31, 1e-9));
  });

  test('сверх лимита: в день — ноль, кольцо — полное', () {
    final MonthBudgetStatus over = MonthBudgetStatus.of(
      limitMinor: 10000,
      spentMinor: 15000,
      today: DateTime(2028, 2, 29),
    );
    expect(over.isOver, isTrue);
    expect(over.remainingMinor, -5000);
    expect(over.perDayMinor, 0);
    expect(over.share, 1);
    expect(over.daysLeft, 1);
    expect(over.paceMinor, 10000);
  });

  test('нулевой лимит — без деления на ноль', () {
    final MonthBudgetStatus zero = MonthBudgetStatus.of(
      limitMinor: 0,
      spentMinor: 0,
      today: DateTime(2026, 12, 1),
    );
    expect(zero.share, 0);
    expect(zero.percentSpent, 0);
  });
}
