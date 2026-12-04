import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/transactions/domain/ledger_day.dart';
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
  test('лента по дням: порядок операций сохраняется, итог дня со знаком', () {
    final List<LedgerDay> days = groupLedgerByDay(<TransactionListItem>[
      _item(1, DateTime(2026, 12, 4, 18), 350000, EntryType.expense),
      _item(2, DateTime(2026, 12, 4, 9), 125000, EntryType.expense),
      _item(3, DateTime(2026, 12, 3, 20), 45000000, EntryType.income),
      _item(4, DateTime(2026, 12, 3, 8), 799000, EntryType.expense),
    ]);

    expect(days.map((LedgerDay d) => d.date), <DateTime>[
      DateTime(2026, 12, 4),
      DateTime(2026, 12, 3),
    ]);
    expect(
      days.map((LedgerDay d) => d.items.map((TransactionListItem i) => i.id)),
      <List<int>>[
        <int>[1, 2],
        <int>[3, 4],
      ],
    );
    // −3 500 − 1 250 = −4 750 ₸; +450 000 − 7 990 = +442 010 ₸.
    expect(days.map((LedgerDay d) => d.netMinor), <int>[-475000, 44201000]);
  });

  test('пустая лента — пусто', () {
    expect(groupLedgerByDay(const <TransactionListItem>[]), isEmpty);
  });

  test('перевод в итог дня не входит', () {
    final List<LedgerDay> days = groupLedgerByDay(<TransactionListItem>[
      _item(1, DateTime(2026, 12, 4, 18), 5000000, EntryType.transfer),
      _item(2, DateTime(2026, 12, 4, 9), 125000, EntryType.expense),
    ]);

    expect(days.single.netMinor, -125000);
  });

  test('заголовок перевода — «со счёта → на счёт»', () {
    final TransactionListItem transfer = TransactionListItem(
      id: 1,
      amountMinor: 5000000,
      type: EntryType.transfer,
      date: DateTime(2026, 12, 4),
      accountName: 'Kaspi Gold',
      transferAccountName: 'Наличные',
      note: 'на мелочи',
    );

    expect(transfer.title('ru'), 'Kaspi Gold → Наличные');
    expect(transfer.title('kk'), 'Kaspi Gold → Наличные');
  });
}
