import 'parsed_entry.dart';

/// Строка выписки, которую записываем: в какой счёт и с какой категорией.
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

/// Запись выписки одной транзакцией базы: или всё, или ничего.
abstract interface class StatementImportStore {
  /// Записывает [entries] с хэшем строки и источником «Выписка»;
  /// возвращает число записанных операций.
  Future<int> save(List<StatementImportEntry> entries);
}
