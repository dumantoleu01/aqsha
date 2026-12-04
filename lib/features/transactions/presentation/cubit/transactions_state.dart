import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/enums.dart';
import '../../domain/bulk_edit_transactions.dart';
import '../../domain/ledger_day.dart';
import '../../domain/transaction_list_item.dart';

part 'transactions_state.freezed.dart';

@freezed
sealed class TransactionsState with _$TransactionsState {
  const factory TransactionsState.loading() = TransactionsLoading;

  /// [selected] — id выбранных операций; не пусто — режим выбора.
  const factory TransactionsState.loaded(
    List<TransactionListItem> items, {
    @Default(<int>{}) Set<int> selected,
  }) = TransactionsLoaded;
}

extension TransactionsLoadedView on TransactionsLoaded {
  bool get isSelecting => selected.isNotEmpty;

  List<TransactionListItem> get selectedItems =>
      items.where((TransactionListItem i) => selected.contains(i.id)).toList();

  /// Итог выбранных: доходы плюс, расходы минус, переводы не в счёт.
  int get selectedNetMinor => netMinorOf(selectedItems);

  /// Тип категории для «Сменить категорию»; `null` — сменить нельзя.
  EntryType? get selectionCategoryType =>
      BulkEditTransactions.categoryTypeOf(selectedItems);
}
