import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/calendar/calendar_month.dart';
import '../../../core/enums.dart';
import 'ledger_month.dart';
import 'transaction_list_item.dart';

part 'month_calendar.freezed.dart';

/// День календаря месяца: расход и доход дня, сегодня ли он, в будущем ли,
/// доля от самого затратного дня и платёж по графику.
@freezed
abstract class CalendarDay with _$CalendarDay {
  const factory CalendarDay({
    /// Число (с 1).
    required int day,
    required int expenseMinor,
    required int incomeMinor,
    required bool isToday,
    required bool isFuture,

    /// Расход дня от самого затратного дня до сегодня, 0…1.
    required double share,

    /// В этот день платёж по графику (обязательные платежи, фаза D).
    @Default(false) bool hasPlannedPayment,
  }) = _CalendarDay;
}

/// Календарь месяца: дни сеткой с понедельника и итоги месяца.
@freezed
abstract class MonthCalendar with _$MonthCalendar {
  const factory MonthCalendar({
    required CalendarMonth month,
    required List<CalendarDay> days,
    required MonthTotals totals,
  }) = _MonthCalendar;

  const MonthCalendar._();

  /// Из записей месяца [items] (подтверждённых). [plannedDays] — числа с
  /// платежами по графику; пока их не знает никто — пусто.
  factory MonthCalendar.build({
    required CalendarMonth month,
    required Iterable<TransactionListItem> items,
    required DateTime today,
    Set<int> plannedDays = const <int>{},
  }) {
    final int n = month.daysInMonth;
    final List<int> expense = List<int>.filled(n, 0);
    final List<int> income = List<int>.filled(n, 0);
    for (final TransactionListItem i in items) {
      if (!month.contains(i.date)) continue;
      if (i.type == EntryType.expense) expense[i.date.day - 1] += i.amountMinor;
      if (i.type == EntryType.income) income[i.date.day - 1] += i.amountMinor;
    }
    final DateTime todayDate = DateTime(today.year, today.month, today.day);
    bool future(int day) => month.day(day).isAfter(todayDate);
    final int max = <int>[
      for (int d = 1; d <= n; d++)
        if (!future(d)) expense[d - 1],
    ].fold(0, (int a, int b) => a > b ? a : b);
    return MonthCalendar(
      month: month,
      totals: MonthTotals.of(
        items.where((TransactionListItem i) => month.contains(i.date)),
      ),
      days: <CalendarDay>[
        for (int d = 1; d <= n; d++)
          CalendarDay(
            day: d,
            expenseMinor: expense[d - 1],
            incomeMinor: income[d - 1],
            isToday: month.day(d) == todayDate,
            isFuture: future(d),
            share: max == 0 || future(d) ? 0 : expense[d - 1] / max,
            hasPlannedPayment: plannedDays.contains(d),
          ),
      ],
    );
  }

  /// Пустые клетки перед 1-м числом (неделя с понедельника).
  int get leadingBlanks => month.firstWeekdayOffset;
}
