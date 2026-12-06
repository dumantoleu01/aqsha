import '../../../core/enums.dart';
import 'table_columns.dart';

/// Подписи экспорта на языке интерфейса: заголовки колонок, типы
/// операций, источники; [languageCode] — язык имён категорий.
class TableExportLabels {
  const TableExportLabels({
    required this.languageCode,
    required this.headers,
    required this.types,
    required this.sources,
  });

  final String languageCode;
  final Map<AqshaColumn, String> headers;
  final Map<EntryType, String> types;
  final Map<TransactionSource, String> sources;

  List<String> get headerRow => <String>[
    for (final AqshaColumn c in AqshaColumn.values) headers[c] ?? c.name,
  ];
}
