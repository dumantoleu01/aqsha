import '../../../core/enums.dart';
import 'transaction.dart';
import 'transaction_list_item.dart';

abstract interface class TransactionsRepository {
  /// Лента подтверждённых операций (свежие сверху) с данными счёта/категории.
  Stream<List<TransactionListItem>> watchTransactions();

  /// Черновики из автозахвата, ожидающие подтверждения.
  Stream<List<TransactionListItem>> watchDrafts();

  Future<int> createTransaction({
    required int accountId,
    int? categoryId,
    required int amountMinor,
    required EntryType type,
    required DateTime date,
    String? note,
    String? merchant,
    String? importHash,
    TransactionStatus? status,
    TransactionSource? source,
  });

  /// Подтверждает черновик (статус → confirmed), опц. меняя счёт/категорию.
  Future<void> confirmDraft(int id, {int? categoryId, int? accountId});

  /// Возвращает подтверждённую операцию в черновики (отмена подтверждения).
  Future<void> revertToDraft(int id, {required int? categoryId});

  /// Дата самой свежей автозаписи (Apple Pay или пуш банка), `null` — не было.
  Stream<DateTime?> watchLatestAutoCaptureAt();

  Future<void> deleteTransaction(int id);

  /// Возвращает те из переданных хэшей импорта, что уже есть в БД.
  Future<Set<String>> findExistingHashes(List<String> hashes);

  /// Операция с данным хэшем импорта/автозаписи или `null`.
  Future<Transaction?> findByImportHash(String hash);

  /// Все операции (любой статус и источник) с датой в `[from, to]`.
  Future<List<Transaction>> findInRange({
    required DateTime from,
    required DateTime to,
  });

  /// Число подтверждённых операций типа [type] по категориям с даты [since].
  Future<Map<int, int>> countConfirmedByCategory({
    required DateTime since,
    required EntryType type,
  });
}
