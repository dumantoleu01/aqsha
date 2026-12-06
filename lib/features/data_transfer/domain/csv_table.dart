import 'csv_codec.dart';
import 'csv_text_decoder.dart';
import 'import_table.dart';

/// Байты файла → таблица: кодировка; разделитель — тот, при котором
/// больше всего строк одной ширины (от двух колонок); строка заголовков —
/// первая строка этой ширины (строки-«шапки» выписок вроде «Период:
/// декабрь» короче и пропускаются). Пустой файл — `null`.
ImportTable? readCsvTable(List<int> bytes) {
  final DecodedCsvText decoded = decodeCsvBytes(bytes);
  _Layout? best;
  for (final String delimiter in csvDelimiters) {
    final _Layout layout = _Layout(
      delimiter,
      parseCsv(decoded.text, delimiter: delimiter),
    );
    if (best == null || layout.betterThan(best)) best = layout;
  }
  final _Layout layout = best!;
  if (layout.rows.isEmpty) return null;
  final int header = layout.rows.indexWhere(
    (List<String> r) => r.length == layout.width,
  );
  return ImportTable(
    headers: layout.rows[header].map((String h) => h.trim()).toList(),
    rows: layout.rows.sublist(header + 1),
    encoding: decoded.encoding,
    delimiter: layout.delimiter,
  );
}

/// Таблица при одном из разделителей: самая частая ширина строк и
/// сколько строк такой ширины.
class _Layout {
  _Layout(this.delimiter, this.rows) {
    final Map<int, int> counts = <int, int>{};
    for (final List<String> r in rows) {
      counts[r.length] = (counts[r.length] ?? 0) + 1;
    }
    for (final MapEntry<int, int> e in counts.entries) {
      if (e.value > support || (e.value == support && e.key > width)) {
        width = e.key;
        support = e.value;
      }
    }
  }

  final String delimiter;
  final List<List<String>> rows;
  int width = 0;
  int support = 0;

  /// Одна колонка — разделитель не тот.
  int get _score => width < 2 ? 0 : support;

  bool betterThan(_Layout other) =>
      _score > other._score ||
      (_score == other._score && width > other.width && _score > 0);
}
