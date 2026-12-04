import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/enums.dart';
import '../../../accounts/domain/account.dart';
import '../../../accounts/domain/accounts_repository.dart';
import '../../../categories/domain/categories_repository.dart';
import '../../../categories/domain/category.dart';
import '../../domain/bulk_edit_transactions.dart';
import '../../domain/transaction.dart';
import '../../domain/transaction_list_item.dart';
import '../../domain/transactions_repository.dart';
import 'transactions_state.dart';

/// Лента операций и режим выбора: выбрать операции или день целиком,
/// сменить им категорию или счёт, удалить с «Отменить».
@injectable
class TransactionsCubit extends Cubit<TransactionsState> {
  TransactionsCubit(this._repo, this._bulk, this._accounts, this._categories)
    : super(const TransactionsState.loading()) {
    _sub = _repo.watchTransactions().listen(_onItems);
  }

  final TransactionsRepository _repo;
  final BulkEditTransactions _bulk;
  final AccountsRepository _accounts;
  final CategoriesRepository _categories;
  late final StreamSubscription<List<TransactionListItem>> _sub;

  /// Смахивание одной операции; вернёт удалённое — для «Отменить».
  Future<List<Transaction>> delete(int id) => _bulk.delete(<int>{id});

  /// Долгий тап или тап в режиме выбора.
  void toggle(int id) => _select((TransactionsLoaded s) {
    final Set<int> next = <int>{...s.selected};
    if (!next.remove(id)) next.add(id);
    return next;
  });

  /// Выбрать все операции дня [day]; если все уже выбраны — снять.
  void toggleDay(DateTime day) => _select((TransactionsLoaded s) {
    final Set<int> ofDay = <int>{
      for (final TransactionListItem i in s.items)
        if (_sameDay(i.date, day)) i.id,
    };
    return s.selected.containsAll(ofDay)
        ? s.selected.difference(ofDay)
        : <int>{...s.selected, ...ofDay};
  });

  /// «Все»: выбрать всю ленту; если уже выбрана вся — снять.
  void selectAll() => _select(
    (TransactionsLoaded s) => s.selected.length == s.items.length
        ? <int>{}
        : s.items.map((TransactionListItem i) => i.id).toSet(),
  );

  void clearSelection() => _select((_) => <int>{});

  Future<List<Transaction>> deleteSelected() async {
    final Set<int> ids = _loaded?.selected ?? <int>{};
    clearSelection();
    return _bulk.delete(ids);
  }

  Future<void> undoDelete(List<Transaction> deleted) =>
      _bulk.undoDelete(deleted);

  /// Активные категории типа выбранных операций (пусто — менять нечему).
  Future<List<Category>> categoryOptions() async {
    final EntryType? type = _loaded?.selectionCategoryType;
    if (type == null) return <Category>[];
    return _categories.watchCategories(type: type).first;
  }

  Future<List<Account>> accountOptions() => _accounts.watchAccounts().first;

  /// Возвращает, скольким операциям поставили категорию.
  Future<int> setCategoryForSelected(Category category) async {
    final List<TransactionListItem> items =
        _loaded?.selectedItems ?? <TransactionListItem>[];
    clearSelection();
    return _bulk.setCategory(items, category);
  }

  /// Возвращает, скольким операциям поставили счёт.
  Future<int> setAccountForSelected(int accountId) async {
    final List<TransactionListItem> items =
        _loaded?.selectedItems ?? <TransactionListItem>[];
    clearSelection();
    return _bulk.setAccount(items, accountId);
  }

  TransactionsLoaded? get _loaded => switch (state) {
    final TransactionsLoaded s => s,
    TransactionsLoading() => null,
  };

  void _onItems(List<TransactionListItem> items) {
    final Set<int> ids = items.map((TransactionListItem i) => i.id).toSet();
    final Set<int> selected = _loaded?.selected.intersection(ids) ?? <int>{};
    emit(TransactionsState.loaded(items, selected: selected));
  }

  void _select(Set<int> Function(TransactionsLoaded) change) {
    final TransactionsLoaded? s = _loaded;
    if (s == null || isClosed) return;
    emit(s.copyWith(selected: change(s)));
  }

  static bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Future<void> close() {
    _sub.cancel();
    return super.close();
  }
}
