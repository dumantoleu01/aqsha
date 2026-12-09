import 'card_target.dart';
import 'parsed_entry.dart';

/// Строка выписки, которую записываем: в какой счёт и с какой категорией.
/// Отрицательный [accountId] — новый счёт [NewStatementAccount.tempId].
class StatementImportEntry {
  const StatementImportEntry({
    required this.accountId,
    required this.entry,
    this.categoryId,
  });

  final int accountId;
  final int? categoryId;
  final ParsedEntry entry;
}

/// Счёт, который создаётся вместе с операциями выписки.
class NewStatementAccount {
  const NewStatementAccount({
    required this.tempId,
    required this.account,
    required this.initialBalanceMinor,
  });

  /// Отрицательный: так на него ссылаются операции, пока он не записан.
  final int tempId;
  final PlannedStatementAccount account;

  /// Начальный остаток: после записи текущий совпадёт с банком.
  final int initialBalanceMinor;
}

/// Что записать одной транзакцией: новые счета, цифры карт у выбранных
/// счетов без цифр, операции.
class StatementImportBatch {
  const StatementImportBatch({
    this.accounts = const <NewStatementAccount>[],
    this.digits = const <int, String>{},
    required this.entries,
  });

  final List<NewStatementAccount> accounts;

  /// Номер счёта → последние цифры карты.
  final Map<int, String> digits;
  final List<StatementImportEntry> entries;
}

/// Запись выписки одной транзакцией базы: или всё, или ничего.
abstract interface class StatementImportStore {
  /// Записывает [batch] (операции — с хэшем строки и источником
  /// «Выписка»); возвращает число записанных операций.
  Future<int> save(StatementImportBatch batch);
}
