import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/calendar/calendar_month.dart';
import '../../../../core/enums.dart';
import '../../../accounts/domain/account.dart';
import '../../domain/bulk_edit_transactions.dart';
import '../../domain/ledger_day.dart';
import '../../domain/ledger_month.dart';
import '../../domain/transaction_list_item.dart';

part 'transactions_state.freezed.dart';

@freezed
sealed class TransactionsState with _$TransactionsState {
  /// Записи месяца [month] ещё грузятся. [accounts] — счета фильтра
  /// (с остатком); пусто — все счета.
  const factory TransactionsState.loading(
    CalendarMonth month, {
    @Default(<Account>[]) List<Account> accounts,
  }) = TransactionsLoading;

  /// Записи месяца [month] (свежие сверху) по счетам [accounts] (пусто —
  /// все). [selected] — id выбранных; не пусто — режим выбора.
  const factory TransactionsState.loaded(
    List<TransactionListItem> items, {
    required CalendarMonth month,
    @Default(<int>{}) Set<int> selected,
    @Default(<Account>[]) List<Account> accounts,
  }) = TransactionsLoaded;
}

extension TransactionsFilterView on TransactionsState {
  /// Счета фильтра; пусто — все.
  Set<int> get accountIds => <int>{for (final Account a in accounts) a.id};

  /// Остаток выбранных счетов вместе.
  int get accountsBalanceMinor =>
      accounts.fold(0, (int sum, Account a) => sum + a.balanceMinor);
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
