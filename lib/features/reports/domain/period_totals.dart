import '../../../core/enums.dart';
import '../../transactions/domain/transaction_list_item.dart';
import 'period_range.dart';

/// Записи вида [kind] (расход или доход) с датой в [range]. Переводы между
/// своими счетами не попадают никогда — они не доход и не расход.
Iterable<TransactionListItem> entriesIn(
  Iterable<TransactionListItem> items,
  EntryType kind,
  PeriodRange range,
) => items.where(
  (TransactionListItem i) =>
      kind != EntryType.transfer && i.type == kind && range.contains(i.date),
);

/// Сумма записей вида [kind] за [range] в тиынах.
int totalIn(
  Iterable<TransactionListItem> items,
  EntryType kind,
  PeriodRange range,
) => entriesIn(
  items,
  kind,
  range,
).fold(0, (int sum, TransactionListItem i) => sum + i.amountMinor);

/// Доля [part] от [whole] в целых процентах, половина — вверх; от нуля — 0.
int wholePercent(int part, int whole) =>
    whole == 0 ? 0 : (part.abs() * 200 + whole.abs()) ~/ (whole.abs() * 2);
