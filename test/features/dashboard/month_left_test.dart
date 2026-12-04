import 'package:aqsha/features/dashboard/domain/month_left.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('остаток — доходы минус расходы, ≈ в день — на оставшиеся дни', () {
    const MonthLeft left = MonthLeft(
      incomeMinor: 100000,
      expenseMinor: 37000,
      daysLeft: 28,
    );
    expect(left.leftMinor, 63000);
    expect(left.perDayMinor, 2250);
    expect(left.shareLeft, closeTo(0.63, 1e-9));
  });

  test('в день округляется вниз до тиына', () {
    const MonthLeft left = MonthLeft(
      incomeMinor: 1000,
      expenseMinor: 0,
      daysLeft: 3,
    );
    expect(left.perDayMinor, 333);
  });

  test('ушли в минус: остаток отрицательный, в день — ноль', () {
    const MonthLeft left = MonthLeft(
      incomeMinor: 10000,
      expenseMinor: 12500,
      daysLeft: 10,
    );
    expect(left.leftMinor, -2500);
    expect(left.perDayMinor, 0);
    expect(left.shareLeft, 0.0);
  });

  test('без доходов доля остатка нулевая', () {
    const MonthLeft left = MonthLeft(
      incomeMinor: 0,
      expenseMinor: 500,
      daysLeft: 5,
    );
    expect(left.shareLeft, 0.0);
    expect(left.perDayMinor, 0);
  });
}
