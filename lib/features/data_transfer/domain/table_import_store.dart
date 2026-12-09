import '../../../core/enums.dart';
import 'table_import_plan.dart';

/// Счёт, которого нет в Aqsha, — из листа «Счета» своего файла. Пока он не
/// записан, операции ссылаются на него отрицательным [tempId].
class PlannedAccount {
  const PlannedAccount({
    required this.tempId,
    required this.name,
    required this.type,
    this.currency = 'KZT',
    this.initialBalanceMinor = 0,
    this.archived = false,
    this.lastDigits,
  });

  final int tempId;
  final String name;
  final AccountType type;
  final String currency;
  final int initialBalanceMinor;
  final bool archived;

  /// Последние 4 цифры карты или счёта.
  final String? lastDigits;
}

/// Категория, которой нет в Aqsha: из листа «Категории» своего файла (со
/// значком и цветом) или только имя из операций (серая «Другое»).
/// Отрицательный [tempId] — как у [PlannedAccount].
class PlannedCategory {
  const PlannedCategory({
    required this.tempId,
    required this.nameKk,
    required this.nameRu,
    required this.type,
    this.iconCodePoint,
    this.colorValue,
    this.archived = false,
  });

  final int tempId;
  final String nameKk;
  final String nameRu;
  final EntryType type;
  final int? iconCodePoint;
  final int? colorValue;
  final bool archived;
}

/// Что записать: новые счета и категории, потом операции. У операций
/// отрицательные номера счёта и категории — [PlannedAccount.tempId] и
/// [PlannedCategory.tempId].
class TableImportBatch {
  const TableImportBatch({
    this.accounts = const <PlannedAccount>[],
    this.categories = const <PlannedCategory>[],
    required this.entries,
  });

  final List<PlannedAccount> accounts;
  final List<PlannedCategory> categories;
  final List<TableImportEntry> entries;
}

/// Запись импорта одной транзакцией базы: или всё, или ничего.
abstract interface class TableImportStore {
  /// Записывает [batch]; возвращает число записанных операций.
  Future<int> save(TableImportBatch batch);
}
