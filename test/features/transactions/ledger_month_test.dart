import 'package:aqsha/core/calendar/calendar_month.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/transactions/domain/ledger_month.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:flutter_test/flutter_test.dart';

TransactionListItem _item(int id, DateTime date, int amount, EntryType type) =>
    TransactionListItem(
      id: id,
      amountMinor: amount,
      type: type,
      date: date,
      accountName: 'Kaspi',
    );

void main() {
  test('итоги месяца: расходы, доходы и баланс без переводов', () {
    final MonthTotals totals = MonthTotals.of(<TransactionListItem>[
      _item(1, DateTime(2026, 12, 17), 18640000, EntryType.expense),
      _item(2, DateTime(2026, 12, 16), 45000000, EntryType.income),
      _item(3, DateTime(2026, 12, 15), 5000000, EntryType.transfer),
    ]);

    expect(
      (totals.expenseMinor, totals.incomeMinor, totals.balanceMinor),
      (18640000, 45000000, 26360000),
    );
  });

  test('пусто — нули', () {
    final MonthTotals totals = MonthTotals.of(const <TransactionListItem>[]);
    expect(
      (totals.expenseMinor, totals.incomeMinor, totals.balanceMinor),
      (0, 0, 0),
    );
  });

  test('группы по месяцам в порядке ленты', () {
    final List<LedgerMonthGroup> groups =
        groupLedgerByMonth(<TransactionListItem>[
          _item(1, DateTime(2026, 12, 17), 189000, EntryType.expense),
          _item(2, DateTime(2026, 12, 6), 420000, EntryType.expense),
          _item(3, DateTime(2026, 11, 28), 165000, EntryType.expense),
          _item(4, DateTime(2025, 12, 31), 100000, EntryType.expense),
        ]);

    expect(groups.map((LedgerMonthGroup g) => g.month), <CalendarMonth>[
      const CalendarMonth(2026, 12),
      const CalendarMonth(2026, 11),
      const CalendarMonth(2025, 12),
    ]);
    expect(
      groups.map(
        (LedgerMonthGroup g) => g.items.map((TransactionListItem i) => i.id),
      ),
      <List<int>>[
        <int>[1, 2],
        <int>[3],
        <int>[4],
      ],
    );
  });
}
