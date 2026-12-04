import 'package:injectable/injectable.dart';

import '../../../core/enums.dart';
import '../../categories/domain/category.dart';
import 'transaction.dart';
import 'transaction_list_item.dart';
import 'transactions_repository.dart';

/// Массовые действия над выбранными операциями: сменить категорию или счёт,
/// удалить (с «Отменить»).
@lazySingleton
class BulkEditTransactions {
  BulkEditTransactions(this._transactions);

  final TransactionsRepository _transactions;

  /// Тип категории, которую можно поставить всем выбранным: общий тип
  /// доходов/расходов (переводы без категорий — не в счёт). Расходы вместе с
  /// доходами или одни переводы — `null`, менять категорию нечему.
  static EntryType? categoryTypeOf(Iterable<TransactionListItem> items) {
    final Set<EntryType> types = <EntryType>{
      for (final TransactionListItem i in items)
        if (!i.isTransfer) i.type,
    };
    return types.length == 1 ? types.single : null;
  }

  /// Ставит [category] операциям её типа; возвращает, скольким поставили.
  Future<int> setCategory(
    Iterable<TransactionListItem> items,
    Category category,
  ) async {
    final Set<int> ids = <int>{
      for (final TransactionListItem i in items)
        if (i.type == category.type) i.id,
    };
    await _transactions.setCategory(ids, category.id);
    return ids.length;
  }

  /// Ставит счёт [accountId]; перевод на этот же счёт пропускается, иначе он
  /// стал бы переводом «сам себе». Возвращает, скольким поставили.
  Future<int> setAccount(
    Iterable<TransactionListItem> items,
    int accountId,
  ) async {
    final Set<int> ids = <int>{
      for (final TransactionListItem i in items)
        if (i.transferAccountId != accountId) i.id,
    };
    await _transactions.setAccount(ids, accountId);
    return ids.length;
  }

  /// Удаляет и возвращает удалённое — для [undoDelete].
  Future<List<Transaction>> delete(Set<int> ids) =>
      _transactions.deleteTransactions(ids);

  Future<void> undoDelete(List<Transaction> deleted) =>
      _transactions.restoreTransactions(deleted);
}
