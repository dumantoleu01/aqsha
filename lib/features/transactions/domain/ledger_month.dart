import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/calendar/calendar_month.dart';
import '../../../core/enums.dart';
import 'ledger_day.dart';
import 'transaction_list_item.dart';

part 'ledger_month.freezed.dart';

/// Итоги месяца (или любой выборки): расходы, доходы и баланс в тиынах.
/// Переводы между своими счетами не входят.
@freezed
abstract class MonthTotals with _$MonthTotals {
  const MonthTotals._();

  const factory MonthTotals({
    required int expenseMinor,
    required int incomeMinor,
  }) = _MonthTotals;

  factory MonthTotals.of(Iterable<TransactionListItem> items) => MonthTotals(
    expenseMinor: sumOfType(items, EntryType.expense),
    incomeMinor: sumOfType(items, EntryType.income),
  );

  /// Доходы минус расходы.
  int get balanceMinor => incomeMinor - expenseMinor;
}

/// Записи одного месяца в порядке ленты (для результатов поиска).
@freezed
abstract class LedgerMonthGroup with _$LedgerMonthGroup {
  const factory LedgerMonthGroup({
    required CalendarMonth month,
    required List<TransactionListItem> items,
  }) = _LedgerMonthGroup;
}

/// Лента [items] (свежие сверху), разбитая на месяцы подряд идущих дат.
List<LedgerMonthGroup> groupLedgerByMonth(List<TransactionListItem> items) {
  final List<LedgerMonthGroup> groups = <LedgerMonthGroup>[];
  for (final TransactionListItem item in items) {
    final CalendarMonth month = CalendarMonth.of(item.date);
    final LedgerMonthGroup? last = groups.lastOrNull;
    if (last != null && last.month == month) {
      groups[groups.length - 1] = last.copyWith(
        items: <TransactionListItem>[...last.items, item],
      );
    } else {
      groups.add(
        LedgerMonthGroup(month: month, items: <TransactionListItem>[item]),
      );
    }
  }
  return groups;
}
