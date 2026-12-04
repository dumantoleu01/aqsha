import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/calendar/calendar_month.dart';
import '../../../../core/enums.dart';
import '../../domain/bulk_edit_transactions.dart';
import '../../domain/ledger_day.dart';
import '../../domain/ledger_month.dart';
import '../../domain/transaction_list_item.dart';

part 'transactions_state.freezed.dart';

@freezed
sealed class TransactionsState with _$TransactionsState {
  /// Записи месяца [month] ещё грузятся.
  const factory TransactionsState.loading(CalendarMonth month) =
      TransactionsLoading;

  /// Записи месяца [month] (свежие сверху). [selected] — id выбранных;
  /// не пусто — режим выбора.
  const factory TransactionsState.loaded(
    List<TransactionListItem> items, {
    required CalendarMonth month,
    @Default(<int>{}) Set<int> selected,
  }) = TransactionsLoaded;
}

extension TransactionsLoadedView on TransactionsLoaded {
  bool get isSelecting => selected.isNotEmpty;

  /// Расходы, доходы и баланс месяца (без переводов).
  MonthTotals get totals => MonthTotals.of(items);

  List<TransactionListItem> get selectedItems =>
      items.where((TransactionListItem i) => selected.contains(i.id)).toList();

  /// Итог выбранных: доходы плюс, расходы минус, переводы не в счёт.
  int get selectedNetMinor => netMinorOf(selectedItems);

  /// Тип категории для «Сменить категорию»; `null` — сменить нельзя.
  EntryType? get selectionCategoryType =>
      BulkEditTransactions.categoryTypeOf(selectedItems);
}
