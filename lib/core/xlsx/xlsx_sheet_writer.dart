import 'xlsx_book.dart';
import 'xlsx_package.dart';
import 'xlsx_serial_date.dart';
import 'xlsx_xml.dart';

/// Общие строки книги: каждый текст хранится один раз, ячейки ссылаются на
/// него номером — так пишет Excel, и так меньше файл.
class XlsxSharedStrings {
  final Map<String, int> _index = <String, int>{};
  int _uses = 0;

  int add(String value) {
    _uses++;
    return _index.putIfAbsent(value, () => _index.length);
  }

  String toXml() {
    final StringBuffer out = StringBuffer(xlsxHead)
      ..write(
        '<sst xmlns="$xlsxMainNs" count="$_uses" '
        'uniqueCount="${_index.length}">',
      );
    for (final String value in _index.keys) {
      out.write('<si><t xml:space="preserve">${xmlText(value)}</t></si>');
    }
    out.write('</sst>');
    return out.toString();
  }
}

/// Сколько символов вмещает ячейка Excel.
const int _maxCellText = 32767;

/// XML листа [sheet]; [selected] — открыт при запуске книги.
String xlsxSheetXml(
  XlsxSheet sheet,
  XlsxSharedStrings strings, {
  required bool selected,
}) {
  final int width = sheet.rows.fold(
    0,
    (int w, List<XlsxCell?> r) => r.length > w ? r.length : w,
  );
  final StringBuffer out = StringBuffer(xlsxHead)
    ..write('<worksheet xmlns="$xlsxMainNs" xmlns:r="$xlsxRelNs">')
    ..write('<dimension ref="${_dimension(width, sheet.rows.length)}"/>')
    ..write(_views(sheet, selected))
    ..write('<sheetFormatPr defaultRowHeight="15"/>')
    ..write(_columns(sheet, width))
    ..write('<sheetData>');
  for (int r = 0; r < sheet.rows.length; r++) {
    _row(out, sheet.rows[r], r, strings, header: sheet.header && r == 0);
  }
  out.write('</sheetData>');
  final String? filter = xlsxFilterRange(sheet);
  if (filter != null) out.write('<autoFilter ref="$filter"/>');
  out
    ..write(_lists(sheet.lists))
    ..write(
      '<pageMargins left="0.7" right="0.7" top="0.75" bottom="0.75" '
      'header="0.3" footer="0.3"/></worksheet>',
    );
  return out.toString();
}

String _dimension(int width, int height) =>
    width == 0 || height == 0 ? 'A1' : 'A1:${xlsxColumnName(width - 1)}$height';

/// Активность листа и закреплённая шапка.
String _views(XlsxSheet sheet, bool selected) {
  final String tab = selected ? ' tabSelected="1"' : '';
  final String pane = sheet.header
      ? '<pane ySplit="1" topLeftCell="A2" activePane="bottomLeft" '
            'state="frozen"/><selection pane="bottomLeft" activeCell="A2" '
            'sqref="A2"/>'
      : '';
  return '<sheetViews><sheetView workbookViewId="0"$tab>$pane'
      '</sheetView></sheetViews>';
}

String _columns(XlsxSheet sheet, int width) {
  if (width == 0) return '';
  final StringBuffer out = StringBuffer('<cols>');
  for (int c = 0; c < width; c++) {
    final double w = c < sheet.columnWidths.length
        ? sheet.columnWidths[c]
        : _autoWidth(sheet, c);
    out.write(
      '<col min="${c + 1}" max="${c + 1}" width="$w" customWidth="1"/>',
    );
  }
  out.write('</cols>');
  return out.toString();
}

/// Ширина по самому длинному значению колонки: от 8 до 60 символов.
double _autoWidth(XlsxSheet sheet, int column) {
  int longest = 0;
  for (final List<XlsxCell?> row in sheet.rows) {
    if (column >= row.length) continue;
    final int length = switch (row[column]) {
      XlsxText(:final String value) => value.length,
      XlsxNumber(:final num value, :final bool money) =>
        value.toString().length + (money ? 4 : 0),
      final XlsxDate d => d.hasTime ? 16 : 10,
      XlsxTime() => 5,
      XlsxBool() => 5,
      null => 0,
    };
    if (length > longest) longest = length;
  }
  return (longest + 3).clamp(8, 60).toDouble();
}

void _row(
  StringBuffer out,
  List<XlsxCell?> row,
  int index,
  XlsxSharedStrings strings, {
  required bool header,
}) {
  final int number = index + 1;
  out.write('<row r="$number">');
  for (int c = 0; c < row.length; c++) {
    final XlsxCell? cell = row[c];
    if (cell == null) continue;
    final String ref = '${xlsxColumnName(c)}$number';
    out.write(_cell(ref, cell, strings, header: header));
  }
  out.write('</row>');
}

String _cell(
  String ref,
  XlsxCell cell,
  XlsxSharedStrings strings, {
  required bool header,
}) {
  switch (cell) {
    case XlsxText(:final String value):
      final String text = value.length > _maxCellText
          ? value.substring(0, _maxCellText)
          : value;
      final String style = header ? ' s="${XlsxStyle.header}"' : '';
      return '<c r="$ref" t="s"$style><v>${strings.add(text)}</v></c>';
    case XlsxNumber(:final num value, :final bool money):
      if (!value.isFinite) return '';
      final String style = money ? ' s="${XlsxStyle.money}"' : '';
      return '<c r="$ref"$style><v>$value</v></c>';
    case final XlsxDate d:
      final int style = d.hasTime ? XlsxStyle.dateTime : XlsxStyle.date;
      return '<c r="$ref" s="$style"><v>${xlsxSerial(d.value)}</v></c>';
    case XlsxTime(:final int hour, :final int minute, :final int second):
      final double serial = xlsxTimeSerial(hour, minute, second);
      return '<c r="$ref" s="${XlsxStyle.time}"><v>$serial</v></c>';
    case XlsxBool(:final bool value):
      return '<c r="$ref" t="b"><v>${value ? 1 : 0}</v></c>';
  }
}

/// Выпадающие списки. Значение с запятой или кавычкой в список Excel не
/// записать — такой список пропускается; длина — до 255 символов.
String _lists(List<XlsxList> lists) {
  final List<String> items = <String>[
    for (final XlsxList list in lists)
      if (_listFormula(list.values) case final String formula)
        '<dataValidation type="list" allowBlank="1" showErrorMessage="1" '
            'sqref="${xlsxColumnName(list.column)}2:'
            '${xlsxColumnName(list.column)}1048576">'
            '<formula1>${xmlText(formula)}</formula1></dataValidation>',
  ];
  if (items.isEmpty) return '';
  return '<dataValidations count="${items.length}">${items.join()}'
      '</dataValidations>';
}

String? _listFormula(List<String> values) {
  if (values.isEmpty) return null;
  if (values.any((String v) => v.contains(',') || v.contains('"'))) {
    return null;
  }
  final String joined = values.join(',');
  return joined.length > 255 ? null : '"$joined"';
}
