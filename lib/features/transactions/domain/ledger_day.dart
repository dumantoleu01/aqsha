import 'package:freezed_annotation/freezed_annotation.dart';

import 'transaction_list_item.dart';

part 'ledger_day.freezed.dart';

/// День ленты операций: дата, операции дня в порядке ленты и итог дня.
@freezed
abstract class LedgerDay with _$LedgerDay {
  const LedgerDay._();

  const factory LedgerDay({
    /// Полночь дня.
    required DateTime date,
    required List<TransactionListItem> items,
  }) = _LedgerDay;

  /// Итог дня: доходы плюс, расходы минус, в тиынах.
  int get netMinor => items.fold(
    0,
    (int sum, TransactionListItem i) =>
        i.isExpense ? sum - i.amountMinor : sum + i.amountMinor,
  );
}

/// Лента [items] (свежие сверху), разбитая на дни подряд идущих дат.
List<LedgerDay> groupLedgerByDay(List<TransactionListItem> items) {
  final List<LedgerDay> days = <LedgerDay>[];
  List<TransactionListItem> current = <TransactionListItem>[];
  DateTime? currentDate;
  void close() {
    final DateTime? date = currentDate;
    if (date != null) days.add(LedgerDay(date: date, items: current));
  }

  for (final TransactionListItem item in items) {
    final DateTime date = DateTime(
      item.date.year,
      item.date.month,
      item.date.day,
    );
    if (date != currentDate) {
      close();
      currentDate = date;
      current = <TransactionListItem>[];
    }
    current.add(item);
  }
  close();
  return days;
}
