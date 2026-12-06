import '../../../core/xlsx/xlsx_book.dart';
import 'import_table.dart';

/// Книга Excel → таблица для импорта: лист с операциями, ячейки — текстом,
/// который понимает разбор CSV (`CellDateReader`, `parseCellAmountMinor`).
///
/// Лист — первый из [operationSheets] (имена листа «Операции» на ru и kk),
/// иначе первый видимый, где есть шапка. Шапка — первая из первых 50 строк
/// с наибольшим числом заполненных ячеек (строки-«шапки» выписок вроде
/// «Период: март» короче). Нет листа с двумя колонками — `null`.
ImportTable? importTableFromXlsx(
  XlsxBook book, {
  List<String> operationSheets = const <String>[],
}) {
  final List<XlsxSheet> candidates = <XlsxSheet>[
    for (final String name in operationSheets) ?book.sheet(name),
    ...book.sheets.where((XlsxSheet s) => !s.hidden),
  ];
  for (final XlsxSheet sheet in candidates) {
    final ImportTable? table = _table(sheet);
    if (table != null) return table;
  }
  return null;
}

ImportTable? _table(XlsxSheet sheet) {
  final List<List<String>> rows = <List<String>>[
    for (final List<XlsxCell?> row in sheet.rows)
      <String>[for (final XlsxCell? c in row) xlsxCellText(c)],
  ];
  int header = -1;
  int widest = 0;
  for (int i = 0; i < rows.length && i < 50; i++) {
    final int filled = rows[i].where((String c) => c.trim().isNotEmpty).length;
    if (filled > widest) {
      widest = filled;
      header = i;
    }
  }
  if (widest < 2) return null;
  final List<String> headers = rows[header]
      .map((String h) => h.trim())
      .toList();
  while (headers.isNotEmpty && headers.last.isEmpty) {
    headers.removeLast();
  }
  return ImportTable(
    headers: headers,
    rows: rows.sublist(header + 1),
    format: TableFileFormat.xlsx,
  );
}

/// Ячейка → текст для разбора: дата `дд.мм.гггг` (с ` чч:мм`, если есть
/// время), время `чч:мм`, целое — без дробной части, дробное — с точкой и
/// двумя знаками (иначе «12.345» прочитается как 12 345), да/нет — `1`/`0`.
String xlsxCellText(XlsxCell? cell) => switch (cell) {
  null => '',
  XlsxText(:final String value) => value,
  final XlsxDate d =>
    d.hasTime
        ? '${_date(d.value)} ${_two(d.value.hour)}:${_two(d.value.minute)}'
        : _date(d.value),
  XlsxTime(:final int hour, :final int minute) =>
    '${_two(hour)}:${_two(minute)}',
  XlsxNumber(:final num value) => _number(value),
  XlsxBool(:final bool value) => value ? '1' : '0',
};

String _number(num value) {
  if (value == value.roundToDouble() && value.abs() < 1e15) {
    return value.toInt().toString();
  }
  return value.toStringAsFixed(2);
}

String _date(DateTime d) => '${_two(d.day)}.${_two(d.month)}.${d.year}';

String _two(int n) => n.toString().padLeft(2, '0');
