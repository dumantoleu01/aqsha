import 'package:aqsha/core/calendar/calendar_month.dart';
import 'package:aqsha/features/reports/domain/year_stats.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:flutter_test/flutter_test.dart';

import 'report_entries.dart';

void main() {
  final DateTime today = DateTime(2026, 5, 17);

  final List<TransactionListItem> items = <TransactionListItem>[
    earn(450000, DateTime(2026, 1, 1, 9)),
    spend(298400, DateTime(2026, 1, 15)),
    spend(1600, DateTime(2026, 1, 31, 23, 59)),
    earn(450000, DateTime(2026, 5, 1)),
    spend(512900, DateTime(2026, 5, 10)),
    transfer(50000, DateTime(2026, 5, 12)),
    spend(777, DateTime(2025, 12, 31, 23)), // прошлый год
  ];

  test('текущий год: месяцы по текущий, свежие сверху', () {
    final YearStats s = YearStats.of(items, year: 2026, today: today);
    expect(s.months.map((MonthStat m) => m.month), <CalendarMonth>[
      for (int m = 5; m >= 1; m--) CalendarMonth(2026, m),
    ]);
    expect(s.canGoNext, isFalse);
  });

  test('месяц: доход, расход и баланс без переводов', () {
    final YearStats s = YearStats.of(items, year: 2026, today: today);
    final MonthStat may = s.months.first;
    expect(may.incomeMinor, 45000000);
    expect(may.expenseMinor, 51290000);
    expect(may.balanceMinor, -6290000);
    final MonthStat jan = s.months.last;
    expect(jan.expenseMinor, 30000000);
    expect(jan.balanceMinor, 15000000);
    expect(s.months[1].isEmpty, isTrue); // апрель
  });

  test('итог года', () {
    final YearStats s = YearStats.of(items, year: 2026, today: today);
    expect(s.incomeMinor, 90000000);
    expect(s.expenseMinor, 81290000);
    expect(s.balanceMinor, 8710000);
  });

  test('прошлый год — все 12 месяцев, вперёд можно', () {
    final YearStats s = YearStats.of(items, year: 2025, today: today);
    expect(s.months, hasLength(12));
    expect(s.months.first.month, const CalendarMonth(2025, 12));
    expect(s.months.first.expenseMinor, 77700);
    expect(s.canGoNext, isTrue);
  });

  test('пустой год — нули', () {
    final YearStats s = YearStats.of(
      <TransactionListItem>[],
      year: 2024,
      today: today,
    );
    expect(s.months, hasLength(12));
    expect(s.balanceMinor, 0);
    expect(s.months.every((MonthStat m) => m.isEmpty), isTrue);
  });
}
