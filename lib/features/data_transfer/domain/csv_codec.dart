/// CSV по RFC 4180: ячейки в кавычках, `""` внутри кавычек — сама
/// кавычка, переносы строк внутри кавычек — часть ячейки. Строки
/// разделяются CRLF, LF или CR.
library;

/// Разделители, которые узнаём сами: Excel в ru/kk-локали пишет `;`,
/// большинство приложений — `,`, «текст Юникод» — табуляцию.
const List<String> csvDelimiters = <String>[';', ',', '\t'];

/// Таблица из [text]: строки ячеек. BOM в начале убирается, строки без
/// единой непустой ячейки пропускаются.
List<List<String>> parseCsv(String text, {required String delimiter}) {
  final _CsvReader reader = _CsvReader(
    text.startsWith('\uFEFF') ? text.substring(1) : text,
    delimiter,
  );
  return <List<String>>[
    for (final List<String> row in reader.rows())
      if (row.any((String cell) => cell.isNotEmpty)) row,
  ];
}

/// Разделитель по первой строке: тот из [csvDelimiters], что встречается
/// чаще вне кавычек; ничего нет — `;`.
String detectCsvDelimiter(String text) {
  final Map<String, int> counts = <String, int>{
    for (final String d in csvDelimiters) d: 0,
  };
  bool quoted = false;
  for (final String char in text.split('')) {
    if (char == '"') quoted = !quoted;
    if (quoted) continue;
    if (char == '\n' || char == '\r') break;
    if (counts.containsKey(char)) counts[char] = counts[char]! + 1;
  }
  String best = csvDelimiters.first;
  for (final String d in csvDelimiters) {
    if (counts[d]! > counts[best]!) best = d;
  }
  return best;
}

/// CSV из строк [rows]: разделитель [delimiter], строки — CRLF (так ждёт
/// Excel), ячейки с разделителем, кавычкой или переносом — в кавычках.
String encodeCsv(List<List<String>> rows, {String delimiter = ';'}) {
  final StringBuffer out = StringBuffer();
  for (final List<String> row in rows) {
    out
      ..writeAll(row.map((String cell) => _quote(cell, delimiter)), delimiter)
      ..write('\r\n');
  }
  return out.toString();
}

String _quote(String cell, String delimiter) {
  final bool plain =
      !cell.contains(delimiter) &&
      !cell.contains('"') &&
      !cell.contains('\n') &&
      !cell.contains('\r');
  if (plain) return cell;
  return '"${cell.replaceAll('"', '""')}"';
}

/// Посимвольный разбор с состоянием «внутри кавычек».
class _CsvReader {
  _CsvReader(this._text, this._delimiter);

  final String _text;
  final String _delimiter;
  int _i = 0;

  Iterable<List<String>> rows() sync* {
    while (_i < _text.length) {
      yield _row();
    }
  }

  List<String> _row() {
    final List<String> cells = <String>[];
    while (true) {
      cells.add(_cell());
      if (_i >= _text.length) return cells;
      final String char = _text[_i];
      if (char == _delimiter) {
        _i++;
        if (_i >= _text.length) return cells..add('');
        continue;
      }
      _skipLineBreak();
      return cells;
    }
  }

  /// Ячейка до разделителя или конца строки; курсор — на них.
  String _cell() {
    if (_i < _text.length && _text[_i] == '"') return _quotedCell();
    final int start = _i;
    while (_i < _text.length && !_isBoundary(_text[_i])) {
      _i++;
    }
    return _text.substring(start, _i);
  }

  String _quotedCell() {
    final StringBuffer cell = StringBuffer();
    _i++; // открывающая кавычка
    while (_i < _text.length) {
      final String char = _text[_i];
      _i++;
      if (char != '"') {
        cell.write(char);
        continue;
      }
      if (_i < _text.length && _text[_i] == '"') {
        cell.write('"');
        _i++;
        continue;
      }
      break; // закрывающая кавычка
    }
    // Мусор после закрывающей кавычки (`"a"b`) — тоже часть ячейки.
    while (_i < _text.length && !_isBoundary(_text[_i])) {
      cell.write(_text[_i]);
      _i++;
    }
    return cell.toString();
  }

  bool _isBoundary(String char) =>
      char == _delimiter || char == '\n' || char == '\r';

  void _skipLineBreak() {
    if (_text[_i] == '\r') _i++;
    if (_i < _text.length && _text[_i] == '\n') _i++;
  }
}
