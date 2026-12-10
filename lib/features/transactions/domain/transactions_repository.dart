import '../../../core/enums.dart';
import 'transaction.dart';
import 'transaction_filter.dart';
import 'transaction_list_item.dart';

abstract interface class TransactionsRepository {
  /// Лента подтверждённых операций (свежие сверху) с данными счёта/категории.
  Stream<List<TransactionListItem>> watchTransactions();

  /// Подтверждённые операции с датой в `[from, to)` (свежие сверху) — месяц
  /// «Операций», календарь, записи дня. [accountIds] — только операции этих
  /// счетов и переводы на них; пусто — все счета.
  Stream<List<TransactionListItem>> watchTransactionsBetween(
    DateTime from,
    DateTime to, {
    Set<int> accountIds = const <int>{},
  });

  /// Подтверждённые операции по всем месяцам, подходящие под [filter]
  /// (свежие сверху). Текст ищется в заметке, месте, названии категории
  /// (kk и ru) без учёта регистра; текст-число — ещё и как сумма в тенге.
  Stream<List<TransactionListItem>> watchSearch(TransactionFilter filter);

  /// Подтверждённые расходы по месяцам года [year]: номер месяца (1…12) →
  /// сумма в тиынах; месяцев без расходов в ответе нет.
  Future<Map<int, int>> expenseByMonth(int year);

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

    /// Счёт-получатель перевода (только для [EntryType.transfer]).
    int? transferAccountId,
  });

  /// Операция по id (любой статус и источник); `null` — нет такой.
  Future<Transaction?> findById(int id);

  /// Сохраняет правку: счёт, категорию, сумму, тип, дату, заметку, место и
  /// счёт перевода. Источник, хэш автозаписи и статус не меняются.
  Future<void> updateTransaction(Transaction transaction);

  /// Массово: одна категория для операций [ids].
  Future<void> setCategory(Set<int> ids, int categoryId);

  /// Массово: один счёт для операций [ids] (у перевода — со счёта).
  Future<void> setAccount(Set<int> ids, int accountId);

  /// Подтверждает черновик (статус → confirmed), опц. меняя счёт/категорию.
  Future<void> confirmDraft(int id, {int? categoryId, int? accountId});

  /// Возвращает подтверждённую операцию в черновики (отмена подтверждения).
  Future<void> revertToDraft(int id, {required int? categoryId});

  /// Дата самой свежей автозаписи (Apple Pay или пуш банка), `null` — не было.
  Stream<DateTime?> watchLatestAutoCaptureAt();

  Future<void> deleteTransaction(int id);

  /// Удаляет операции [ids] и возвращает их целиком — для «Отменить».
  Future<List<Transaction>> deleteTransactions(Set<int> ids);

  /// Возвращает удалённые операции как были (те же id, источник, хэш).
  Future<void> restoreTransactions(List<Transaction> deleted);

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
