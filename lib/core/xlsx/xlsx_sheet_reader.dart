import 'package:xml/xml_events.dart';

import 'xlsx_book.dart';
import 'xlsx_exception.dart';
import 'xlsx_serial_date.dart';
import 'xlsx_xml.dart';

/// Что нужно листу из книги: общие строки, какие стили — даты, система
/// дат и предел строк.
class XlsxSheetContext {
  const XlsxSheetContext({
    required this.strings,
    required this.dateStyles,
    required this.date1904,
    required this.maxRows,
  });

  final List<String> strings;
  final List<bool> dateStyles;
  final bool date1904;
  final int maxRows;
}

/// Строки листа из XML: ячейки по колонкам (`null` — пусто), пустые
/// строки пропускаются. У формулы берётся последнее посчитанное значение
/// (`<v>`); не посчитано — пусто.
List<List<XlsxCell?>> readXlsxSheetRows(String xml, XlsxSheetContext ctx) {
  final _SheetState s = _SheetState(ctx);
  for (final XmlEvent e in xmlEvents(xml)) {
    switch (e) {
      case XmlStartElementEvent():
        s.start(xmlLocal(e.name), e);
      case XmlEndElementEvent():
        s.end(xmlLocal(e.name));
      case XmlTextEvent() when s.inValue:
        s.value.write(e.value);
      case XmlCDATAEvent() when s.inValue:
        s.value.write(e.value);
      default:
        break;
    }
  }
  return s.rows;
}

class _SheetState {
  _SheetState(this.ctx);

  final XlsxSheetContext ctx;
  final List<List<XlsxCell?>> rows = <List<XlsxCell?>>[];
  final StringBuffer value = StringBuffer();
  List<XlsxCell?>? row;
  int nextColumn = 0;
  bool inValue = false;
  bool inInline = false;

  // Текущая ячейка: колонка (`-1` — вне ячейки), тип и стиль.
  int column = -1;
  String? type;
  int style = 0;

  void start(String name, XmlStartElementEvent e) {
    switch (name) {
      case 'row':
        row = e.isSelfClosing ? null : <XlsxCell?>[];
        nextColumn = 0;
      case 'c':
        final String? ref = xmlAttr(e, 'r');
        final int at =
            (ref == null ? null : xlsxColumnIndex(ref)) ?? nextColumn;
        nextColumn = at + 1;
        if (e.isSelfClosing || row == null) return;
        column = at;
        type = xmlAttr(e, 't');
        style = int.tryParse(xmlAttr(e, 's') ?? '') ?? 0;
        value.clear();
      case 'v':
        inValue = column >= 0 && !e.isSelfClosing;
      case 'is':
        inInline = !e.isSelfClosing;
      case 't' when inInline:
        inValue = column >= 0 && !e.isSelfClosing;
    }
  }

  void end(String name) {
    switch (name) {
      case 'v' || 't':
        inValue = false;
      case 'is':
        inInline = false;
      case 'c':
        _put(_cell(value.toString()));
        column = -1;
      case 'row':
        final List<XlsxCell?>? done = row;
        row = null;
        if (done == null || done.every((XlsxCell? c) => c == null)) return;
        rows.add(done);
        if (rows.length > ctx.maxRows) {
          throw XlsxException(XlsxProblem.tooLarge, 'rows > ${ctx.maxRows}');
        }
    }
  }

  void _put(XlsxCell? cell) {
    final List<XlsxCell?>? target = row;
    if (cell == null || target == null || column < 0) return;
    while (target.length < column) {
      target.add(null);
    }
    if (target.length == column) {
      target.add(cell);
    } else {
      target[column] = cell;
    }
  }

  XlsxCell? _cell(String raw) {
    final String trimmed = raw.trim();
    switch (type) {
      case 's':
        final int? i = int.tryParse(trimmed);
        if (i == null || i < 0 || i >= ctx.strings.length) return null;
        return _text(ctx.strings[i]);
      case 'inlineStr' || 'str':
        return _text(raw);
      case 'b':
        return trimmed.isEmpty
            ? null
            : XlsxBool(trimmed == '1' || trimmed.toLowerCase() == 'true');
      case 'e':
        return null;
      case 'd':
        final DateTime? d = DateTime.tryParse(trimmed);
        if (d == null) return _text(raw);
        return XlsxDate(
          DateTime(d.year, d.month, d.day, d.hour, d.minute, d.second),
        );
      default:
        return _number(trimmed);
    }
  }

  static XlsxCell? _text(String s) => s.isEmpty ? null : XlsxText(s);

  XlsxCell? _number(String raw) {
    if (raw.isEmpty) return null;
    final num? n = num.tryParse(raw);
    if (n == null) return XlsxText(raw);
    final bool date = style < ctx.dateStyles.length && ctx.dateStyles[style];
    // 2 958 465 — 31.12.9999, последняя дата Excel.
    if (!date || n < 0 || n > 2958466) return XlsxNumber(n);
    // Время дня: Excel и LibreOffice пишут долю суток (0,5), Numbers —
    // с датой 31.12.1899 (1,5). Дат до 1900 года в учёте не бывает.
    if (n < 2) {
      final int seconds = (n * 86400).round() % 86400;
      return XlsxTime(seconds ~/ 3600, seconds ~/ 60 % 60, seconds % 60);
    }
    return XlsxDate(xlsxSerialToDate(n.toDouble(), date1904: ctx.date1904));
  }
}
