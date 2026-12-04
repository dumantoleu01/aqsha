import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums.dart';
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

  /// Итог дня (см. [netMinorOf]).
  int get netMinor => netMinorOf(items);

  /// Расходы дня (без переводов), в тиынах.
  int get expenseMinor => sumOfType(items, EntryType.expense);

  /// Доходы дня (без переводов), в тиынах.
  int get incomeMinor => sumOfType(items, EntryType.income);
}

/// Сумма операций типа [type], в тиынах.
int sumOfType(Iterable<TransactionListItem> items, EntryType type) => items
    .where((TransactionListItem i) => i.type == type)
    .fold(0, (int sum, TransactionListItem i) => sum + i.amountMinor);

/// Итог операций: доходы плюс, расходы минус, в тиынах. Переводы между
/// своими счетами в итог не входят.
int netMinorOf(Iterable<TransactionListItem> items) => items.fold(
  0,
  (int sum, TransactionListItem i) => switch (i.type) {
    EntryType.income => sum + i.amountMinor,
    EntryType.expense => sum - i.amountMinor,
    EntryType.transfer => sum,
  },
);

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
