import '../../accounts/domain/account.dart';
import '../../categories/domain/category.dart';
import 'table_entry_draft.dart';
import 'table_import_store.dart';
import 'workbook_meta.dart';

/// Что, кроме операций, есть в своей книге: все счета и категории с
/// листов (временные номера `-1, -2…`) и служебный лист.
class WorkbookExtras {
  const WorkbookExtras({
    required this.meta,
    this.accounts = const <PlannedAccount>[],
    this.categories = const <PlannedCategory>[],
  });

  final WorkbookMeta meta;
  final List<PlannedAccount> accounts;
  final List<PlannedCategory> categories;

  /// Счета книги, которых нет среди [existing] (имя без регистра).
  List<PlannedAccount> missingAccounts(List<Account> existing) {
    final Set<String> names = <String>{
      for (final Account a in existing) normalizeImportName(a.name),
    };
    return <PlannedAccount>[
      for (final PlannedAccount a in accounts)
        if (!names.contains(normalizeImportName(a.name))) a,
    ];
  }

  /// Категории книги, которых нет среди [existing]: того же типа, имя на
  /// любом языке совпадает с любым из двух имён.
  List<PlannedCategory> missingCategories(List<Category> existing) =>
      <PlannedCategory>[
        for (final PlannedCategory c in categories)
          if (!existing.any((Category e) => _same(e, c))) c,
      ];

  static bool _same(Category e, PlannedCategory c) {
    if (e.type != c.type) return false;
    final Set<String> mine = <String>{
      normalizeImportName(e.nameKk),
      normalizeImportName(e.nameRu),
    };
    return mine.contains(normalizeImportName(c.nameKk)) ||
        mine.contains(normalizeImportName(c.nameRu));
  }
}

/// Новый счёт как запись Aqsha с временным номером — чтобы план и выбор
/// «Счёта по умолчанию» нашли его по имени.
Account plannedAccountRow(PlannedAccount a) => Account(
  id: a.tempId,
  name: a.name,
  type: a.type,
  currency: a.currency,
  initialBalanceMinor: a.initialBalanceMinor,
  isArchived: a.archived,
  lastDigits: a.lastDigits,
);

/// Новая категория как запись Aqsha с временным номером.
Category plannedCategoryRow(PlannedCategory c) => Category(
  id: c.tempId,
  nameKk: c.nameKk,
  nameRu: c.nameRu,
  type: c.type,
  iconCodePoint: c.iconCodePoint,
  colorValue: c.colorValue,
  isArchived: c.archived,
);
