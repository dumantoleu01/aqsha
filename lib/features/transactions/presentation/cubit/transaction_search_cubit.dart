import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/enums.dart';
import '../../../accounts/domain/account.dart';
import '../../../accounts/domain/accounts_repository.dart';
import '../../../categories/domain/categories_repository.dart';
import '../../../categories/domain/category.dart';
import '../../domain/transaction_filter.dart';
import '../../domain/transaction_list_item.dart';
import '../../domain/transactions_repository.dart';
import 'transaction_search_state.dart';

/// Поиск по всем месяцам (или по периоду): текст — с паузой [debounce]
/// после последней буквы, фильтры (счёт, категория, тип, источник, период)
/// — сразу. Найденное
/// обновляется вживую (правка записи из результатов видна сразу).
@injectable
class TransactionSearchCubit extends Cubit<TransactionSearchState> {
  TransactionSearchCubit(
    this._repo,
    this._accounts,
    this._categories, {
    @ignoreParam Duration debounce = defaultDebounce,
  }) : _debounce = debounce,
       super(const TransactionSearchState()) {
    _loadOptions();
  }

  static const Duration defaultDebounce = Duration(milliseconds: 300);

  final TransactionsRepository _repo;
  final AccountsRepository _accounts;
  final CategoriesRepository _categories;
  final Duration _debounce;
  Timer? _timer;
  StreamSubscription<List<TransactionListItem>>? _sub;

  TransactionFilter get _filter => state.filter;

  void setText(String text) =>
      _apply(_filter.copyWith(text: text), debounced: true);

  void setAccounts(Set<int> ids) => _apply(_filter.copyWith(accountIds: ids));

  void setCategories(Set<int> ids) =>
      _apply(_filter.copyWith(categoryIds: ids));

  void setTypes(Set<EntryType> types) => _apply(_filter.copyWith(types: types));

  void setSources(Set<TransactionSource> sources) =>
      _apply(_filter.copyWith(sources: sources));

  /// Открыть поиск с готовым фильтром (из «Отчётов»: категория за период)
  /// — ищет сразу, без паузы.
  void open(TransactionFilter filter) => _apply(filter);

  /// Период: с [first] по [last] включительно (дни).
  void setPeriod(DateTime first, DateTime last) => _apply(
    _filter.copyWith(
      from: DateTime(first.year, first.month, first.day),
      to: DateTime(last.year, last.month, last.day + 1),
    ),
  );

  /// Убрать границы периода — снова по всем месяцам.
  void clearPeriod() => _apply(_filter.copyWith(from: null, to: null));

  void _apply(TransactionFilter filter, {bool debounced = false}) {
    if (isClosed) return;
    _timer?.cancel();
    if (filter.isEmpty) {
      _sub?.cancel();
      emit(state.copyWith(filter: filter, results: null));
      return;
    }
    emit(state.copyWith(filter: filter));
    if (debounced) {
      _timer = Timer(_debounce, _search);
    } else {
      _search();
    }
  }

  void _search() {
    final TransactionFilter filter = _filter;
    _sub?.cancel();
    _sub = _repo.watchSearch(filter).listen((List<TransactionListItem> items) {
      if (!isClosed && _filter == filter) {
        emit(state.copyWith(results: items));
      }
    });
  }

  Future<void> _loadOptions() async {
    final List<Account> accounts = await _accounts.watchAccounts().first;
    final List<Category> categories = await _categories.watchCategories().first;
    if (isClosed) return;
    emit(state.copyWith(accounts: accounts, categories: categories));
  }

  @override
  Future<void> close() async {
    _timer?.cancel();
    await _sub?.cancel();
    return super.close();
  }
}
