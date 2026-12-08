import '../../../core/xlsx/xlsx_book.dart';
import 'table_export_period.dart';

/// Служебный скрытый лист книги Aqsha: версия формата, язык подписей и
/// период. По нему импорт узнаёт свой файл и предупреждает, что файл за
/// период не годится для переезда.
const String workbookMetaSheetName = '_aqsha';

/// Версия формата книги. Меняется, когда колонки читаются по-другому.
/// 1 — операции одним листом «Операции»; 2 — листы «Расходы», «Доходы»,
/// «Переводы» (суммы без минуса).
const int workbookFormatVersion = 2;

/// Что записано на служебном листе.
class WorkbookMeta {
  const WorkbookMeta({
    required this.version,
    required this.languageCode,
    required this.period,
    this.from,
    this.to,
    this.exportedAt,
  });

  final int version;
  final String languageCode;
  final TableExportPeriod period;

  /// Первый и последний день операций; «всё время» — `null`.
  final DateTime? from;
  final DateTime? to;
  final DateTime? exportedAt;

  /// Файл со всеми операциями — годится для переезда на чистый телефон.
  bool get isComplete => period == TableExportPeriod.allTime;
}

const String _format = 'format';
const String _version = 'version';
const String _language = 'language';
const String _period = 'period';
const String _from = 'from';
const String _to = 'to';
const String _exported = 'exported';

/// Скрытый лист «ключ — значение».
XlsxSheet workbookMetaSheet(WorkbookMeta meta) => XlsxSheet(
  name: workbookMetaSheetName,
  hidden: true,
  rows: <List<XlsxCell?>>[
    const <XlsxCell?>[XlsxText(_format), XlsxText('aqsha')],
    <XlsxCell?>[const XlsxText(_version), XlsxNumber(meta.version)],
    <XlsxCell?>[const XlsxText(_language), XlsxText(meta.languageCode)],
    <XlsxCell?>[const XlsxText(_period), XlsxText(meta.period.name)],
    if (meta.from case final DateTime from)
      <XlsxCell?>[const XlsxText(_from), XlsxDate(from)],
    if (meta.to case final DateTime to)
      <XlsxCell?>[const XlsxText(_to), XlsxDate(to)],
    if (meta.exportedAt case final DateTime at)
      <XlsxCell?>[const XlsxText(_exported), XlsxDate(at)],
  ],
);

/// Служебный лист книги [book]; нет его или он чужой — `null`.
WorkbookMeta? readWorkbookMeta(XlsxBook book) {
  final XlsxSheet? sheet = book.sheet(workbookMetaSheetName);
  if (sheet == null) return null;
  final Map<String, XlsxCell?> values = <String, XlsxCell?>{
    for (final List<XlsxCell?> row in sheet.rows)
      if (row.firstOrNull case XlsxText(:final String value))
        value: row.length > 1 ? row[1] : null,
  };
  if (values[_format] != const XlsxText('aqsha')) return null;
  final XlsxCell? version = values[_version];
  final XlsxCell? language = values[_language];
  final XlsxCell? period = values[_period];
  return WorkbookMeta(
    version: version is XlsxNumber ? version.value.toInt() : 0,
    languageCode: language is XlsxText ? language.value : 'ru',
    period: TableExportPeriod.values.firstWhere(
      (TableExportPeriod p) => period is XlsxText && p.name == period.value,
      orElse: () => TableExportPeriod.custom,
    ),
    from: _date(values[_from]),
    to: _date(values[_to]),
    exportedAt: _date(values[_exported]),
  );
}

DateTime? _date(XlsxCell? cell) => cell is XlsxDate ? cell.value : null;
