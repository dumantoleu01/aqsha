import 'package:aqsha/core/calendar/calendar_month.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/transactions/domain/month_calendar.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:flutter_test/flutter_test.dart';

TransactionListItem _item(DateTime date, int amount, EntryType type) =>
    TransactionListItem(
      id: date.day,
      amountMinor: amount,
      type: type,
      date: date,
      accountName: 'Kaspi',
    );

void main() {
  const CalendarMonth dec = CalendarMonth(2026, 12);
  final List<TransactionListItem> items = <TransactionListItem>[
    _item(DateTime(2026, 12, 17, 9), 664000, EntryType.expense),
    _item(DateTime(2026, 12, 16, 18), 45000000, EntryType.income),
    _item(DateTime(2026, 12, 16, 12), 1299000, EntryType.expense),
    _item(DateTime(2026, 12, 16, 10), 5000000, EntryType.transfer),
    _item(DateTime(2026, 12, 2, 10), 540000, EntryType.expense),
  ];

  MonthCalendar build({DateTime? today, Set<int> planned = const <int>{}}) =>
      MonthCalendar.build(
        month: dec,
        items: items,
        today: today ?? DateTime(2026, 12, 17, 14, 32),
        plannedDays: planned,
      );

  test(
    'неделя с понедельника: 1 декабря 2026 — вторник, одна пустая клетка',
    () {
      final MonthCalendar c = build();
      expect(c.leadingBlanks, 1);
      expect(c.days, hasLength(31));
      expect(const CalendarMonth(2026, 6).firstWeekdayOffset, 0); // пн
      expect(const CalendarMonth(2026, 11).firstWeekdayOffset, 6); // вс
    },
  );

  test('в дне — расход и доход отдельно, перевод не в счёт', () {
    final CalendarDay d16 = build().days[15];
    expect(
      (d16.day, d16.expenseMinor, d16.incomeMinor),
      (16, 1299000, 45000000),
    );
    expect(build().totals.expenseMinor, 2503000);
  });

  test('сегодня, будущие дни и доля от самого затратного дня', () {
    final MonthCalendar c = build();
    expect(c.days[16].isToday, isTrue);
    expect(c.days[16].isFuture, isFalse);
    expect(c.days[17].isFuture, isTrue);
    expect(c.days[15].share, 1.0);
    expect(c.days[1].share, closeTo(540000 / 1299000, 1e-9));
    expect(c.days[17].share, 0);
  });

  test('прошлый месяц — без «сегодня» и будущих дней', () {
    final MonthCalendar c = build(today: DateTime(2027, 1, 3));
    expect(c.days.any((CalendarDay d) => d.isToday || d.isFuture), isFalse);
  });

  test('точка расширения: дни запланированных платежей', () {
    final MonthCalendar c = build(planned: <int>{9, 20});
    expect(
      c.days
          .where((CalendarDay d) => d.hasPlannedPayment)
          .map((CalendarDay d) => d.day),
      <int>[9, 20],
    );
  });
}
