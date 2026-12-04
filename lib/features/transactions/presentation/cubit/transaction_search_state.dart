import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../accounts/domain/account.dart';
import '../../../categories/domain/category.dart';
import '../../domain/ledger_day.dart';
import '../../domain/ledger_month.dart';
import '../../domain/transaction_filter.dart';
import '../../domain/transaction_list_item.dart';

part 'transaction_search_state.freezed.dart';

/// Поиск по записям: запрос и фильтры, варианты фильтров и найденное.
@freezed
abstract class TransactionSearchState with _$TransactionSearchState {
  const TransactionSearchState._();

  const factory TransactionSearchState({
    @Default(TransactionFilter()) TransactionFilter filter,

    /// Активные счета и категории — варианты фильтров.
    @Default(<Account>[]) List<Account> accounts,
    @Default(<Category>[]) List<Category> categories,

    /// Найденное (свежие сверху); `null` — искать нечего.
    List<TransactionListItem>? results,
  }) = _TransactionSearchState;

  /// Найденное по месяцам.
  List<LedgerMonthGroup> get groups =>
      groupLedgerByMonth(results ?? const <TransactionListItem>[]);

  int get found => results?.length ?? 0;

  /// Поиск ограничен периодом дат (открыт из «Отчётов»).
  bool get hasPeriod => filter.hasPeriod;

  /// Итог найденного: доходы плюс, расходы минус, переводы не в счёт.
  int get netMinor => netMinorOf(results ?? const <TransactionListItem>[]);
}
