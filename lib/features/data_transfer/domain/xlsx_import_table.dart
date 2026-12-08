import '../../../core/xlsx/xlsx_book.dart';
import 'import_table.dart';

/// Лист операций, который импорт ищет по имени: «Расходы», «Доходы»,
/// «Переводы» своей книги или «Операции» книги версии 1. У листа одного
/// типа пустой «Тип» (колонка [typeHeader]) заполняется [typeLabel] —
/// строку, дописанную в «Расходы» без типа, не примем за доход.
class OperationSheet {
  const OperationSheet(this.name, {this.typeLabel, this.typeHeader});

  final String name;
  final String? typeLabel;
  final String? typeHeader;
}

/// Книга Excel → таблица для импорта, ячейки — текстом, который понимает
/// разбор CSV (`CellDateReader`, `parseCellAmountMinor`).
///
/// Есть листы из [operationSheets] — их строки идут подряд (листы с другой
/// шапкой, чем у первого, пропускаются). Нет — первый видимый лист, где
/// есть шапка. Шапка — первая из первых 50 строк с наибольшим числом
/// заполненных ячеек (строки-«шапки» выписок вроде «Период: март» короче).
/// Нет листа с двумя колонками — `null`.
ImportTable? importTableFromXlsx(
  XlsxBook book, {
  List<OperationSheet> operationSheets = const <OperationSheet>[],
}) {
  ImportTable? combined;
  final Set<XlsxSheet> seen = <XlsxSheet>{};
  for (final OperationSheet want in operationSheets) {
    final XlsxSheet? sheet = book.sheet(want.name);
    if (sheet == null || !seen.add(sheet)) continue;
    final ImportTable? table = _table(sheet);
    if (table == null) continue;
    final List<List<String>> rows = _typed(table, want);
    if (combined == null) {
      combined = ImportTable(
        headers: table.headers,
        rows: rows,
        format: TableFileFormat.xlsx,
      );
    } else if (_sameHeaders(combined.headers, table.headers)) {
      combined.rows.addAll(rows);
    }
  }
  if (combined != null) return combined;
  for (final XlsxSheet sheet in book.sheets.where((XlsxSheet s) => !s.hidden)) {
    final ImportTable? table = _table(sheet);
    if (table != null) return table;
  }
  return null;
}

/// Строки листа [want] с заполненным «Типом», если он пуст.
List<List<String>> _typed(ImportTable table, OperationSheet want) {
  final int column = want.typeHeader == null
      ? -1
      : table.headers.indexOf(want.typeHeader!);
  final String? label = want.typeLabel;
  if (column < 0 || label == null) return <List<String>>[...table.rows];
  return <List<String>>[
    for (final List<String> row in table.rows)
      if (column < row.length && row[column].trim().isNotEmpty)
        row
      else
        <String>[
          for (int i = 0; i < row.length || i <= column; i++)
            i == column ? label : (i < row.length ? row[i] : ''),
        ],
  ];
}

bool _sameHeaders(List<String> a, List<String> b) =>
    a.length == b.length &&
    <int>[for (int i = 0; i < a.length; i++) i].every((int i) => a[i] == b[i]);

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
