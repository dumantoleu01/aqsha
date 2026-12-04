import 'package:aqsha/features/dashboard/domain/daily_spend.dart';
import 'package:aqsha/features/dashboard/domain/today_allowance.dart';
import 'package:flutter_test/flutter_test.dart';

/// Декабрь (31 день), сегодня 4-е: до вчера — 300, сегодня — 300.
final DailySpend _december = DailySpend(
  byDayMinor: <int>[100, 200, 0, 300, ...List<int>.filled(27, 0)],
  today: 4,
);

void main() {
  test('от бюджетов: (лимиты − траты до вчера) / дней осталось − сегодня', () {
    final TodayAllowance a = TodayAllowance.of(
      daily: _december,
      budgetsMinor: 31000,
      incomeMinor: 999999,
    );
    expect(a.source, AllowanceSource.budgets);
    // (31 000 − 300) / 28 = 1096,4… → 1096.
    expect(a.dailyMinor, 1096);
    expect(a.spentTodayMinor, 300);
    expect(a.leftMinor, 796);
    expect(a.isOver, isFalse);
    expect(a.share, closeTo(796 / 1096, 1e-9));
  });

  test('без бюджетов — от дохода месяца', () {
    final TodayAllowance a = TodayAllowance.of(
      daily: _december,
      budgetsMinor: 0,
      incomeMinor: 56000,
    );
    expect(a.source, AllowanceSource.income);
    // (56 000 − 300) / 28 = 1989,2… → 1989.
    expect(a.dailyMinor, 1989);
    expect(a.leftMinor, 1689);
  });

  test('сегодня потрачено больше можного: перерасход, кольцо пустое', () {
    final TodayAllowance a = TodayAllowance.of(
      daily: _december,
      budgetsMinor: 3100,
      incomeMinor: 0,
    );
    // (3100 − 300) / 28 = 100; сегодня 300.
    expect(a.dailyMinor, 100);
    expect(a.leftMinor, -200);
    expect(a.isOver, isTrue);
    expect(a.share, 0.0);
  });

  test('всё выбрано ещё до сегодня: на сегодня ноль, а не минус', () {
    final TodayAllowance a = TodayAllowance.of(
      daily: _december,
      budgetsMinor: 200,
      incomeMinor: 0,
    );
    expect(a.dailyMinor, 0);
    expect(a.leftMinor, -300);
    expect(a.share, 0.0);
  });

  test('ни бюджетов, ни дохода — считать не из чего', () {
    final TodayAllowance a = TodayAllowance.of(
      daily: _december,
      budgetsMinor: 0,
      incomeMinor: 0,
    );
    expect(a.source, AllowanceSource.none);
    expect(a.dailyMinor, 0);
    expect(a.share, 0.0);
  });
}
