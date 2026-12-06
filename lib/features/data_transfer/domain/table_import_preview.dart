import 'table_import_plan.dart';
import 'table_import_store.dart';
import 'table_rows.dart';
import 'workbook_meta.dart';

/// Предпросмотр импорта: план, какие его операции уже есть в Aqsha и —
/// для своей книги Excel — каких счетов и категорий с её листов нет.
class TableImportPreview {
  const TableImportPreview({
    required this.plan,
    required this.duplicates,
    this.plannedAccounts = const <PlannedAccount>[],
    this.plannedCategories = const <PlannedCategory>[],
    this.meta,
  });

  final TableImportPlan plan;

  /// Индексы [TableImportPlan.entries], которые уже есть в базе.
  final Set<int> duplicates;

  /// Счета и категории своей книги, которых нет в Aqsha, — создаются все.
  final List<PlannedAccount> plannedAccounts;
  final List<PlannedCategory> plannedCategories;

  /// Служебный лист своей книги; чужой файл — `null`.
  final WorkbookMeta? meta;

  /// Своя книга не за всё время: на чистом телефоне балансы не сойдутся.
  bool get partialWorkbook => meta != null && !meta!.isComplete;

  /// Что будет записано.
  List<TableImportEntry> get toImport => <TableImportEntry>[
    for (final (int i, TableImportEntry e) in plan.entries.indexed)
      if (!duplicates.contains(i)) e,
  ];

  /// Индексы новых категорий, которые нужны записываемым операциям.
  Set<int> get usedNewCategories => <int>{
    for (final TableImportEntry e in toImport) ?e.newCategory,
  };

  /// «Будут созданы: …» — имена новых категорий по порядку появления.
  List<String> get newCategoryNames => <String>[
    for (final (int i, NewTableCategory c) in plan.newCategories.indexed)
      if (usedNewCategories.contains(i)) c.name,
  ];

  /// Пропущенные строки по причинам, вместе с дублями.
  Map<TableSkipReason, int> get skipped => <TableSkipReason, int>{
    ...plan.skipped,
    if (duplicates.isNotEmpty) TableSkipReason.duplicate: duplicates.length,
  };
}
