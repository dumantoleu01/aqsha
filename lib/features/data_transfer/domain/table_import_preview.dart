import 'table_import_plan.dart';
import 'table_rows.dart';

/// Предпросмотр импорта: план и какие его операции уже есть в Aqsha.
class TableImportPreview {
  const TableImportPreview({required this.plan, required this.duplicates});

  final TableImportPlan plan;

  /// Индексы [TableImportPlan.entries], которые уже есть в базе.
  final Set<int> duplicates;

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
