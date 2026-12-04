import 'csv_import_plan.dart';
import 'csv_rows.dart';

/// Предпросмотр импорта: план и какие его операции уже есть в Aqsha.
class CsvImportPreview {
  const CsvImportPreview({required this.plan, required this.duplicates});

  final CsvImportPlan plan;

  /// Индексы [CsvImportPlan.entries], которые уже есть в базе.
  final Set<int> duplicates;

  /// Что будет записано.
  List<CsvImportEntry> get toImport => <CsvImportEntry>[
    for (final (int i, CsvImportEntry e) in plan.entries.indexed)
      if (!duplicates.contains(i)) e,
  ];

  /// Индексы новых категорий, которые нужны записываемым операциям.
  Set<int> get usedNewCategories => <int>{
    for (final CsvImportEntry e in toImport) ?e.newCategory,
  };

  /// «Будут созданы: …» — имена новых категорий по порядку появления.
  List<String> get newCategoryNames => <String>[
    for (final (int i, NewCsvCategory c) in plan.newCategories.indexed)
      if (usedNewCategories.contains(i)) c.name,
  ];

  /// Пропущенные строки по причинам, вместе с дублями.
  Map<CsvSkipReason, int> get skipped => <CsvSkipReason, int>{
    ...plan.skipped,
    if (duplicates.isNotEmpty) CsvSkipReason.duplicate: duplicates.length,
  };
}
