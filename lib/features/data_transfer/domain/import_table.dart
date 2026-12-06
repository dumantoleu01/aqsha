import 'csv_text_decoder.dart';

/// Прочитанный CSV: заголовки, строки данных, кодировка и разделитель.
class ImportTable {
  const ImportTable({
    required this.headers,
    required this.rows,
    required this.encoding,
    required this.delimiter,
  });

  final List<String> headers;
  final List<List<String>> rows;
  final CsvTextEncoding encoding;
  final String delimiter;

  /// Пример значения колонки [column] — первое непустое; нет — пусто.
  String sample(int column) {
    for (final List<String> row in rows) {
      if (column < row.length && row[column].trim().isNotEmpty) {
        return row[column].trim();
      }
    }
    return '';
  }
}
