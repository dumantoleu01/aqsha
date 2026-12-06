import 'csv_text_decoder.dart';

/// Откуда таблица: текстовый CSV или лист книги Excel.
enum TableFileFormat { csv, xlsx }

/// Прочитанная таблица (CSV или лист Excel): заголовки и строки данных
/// текстом. Кодировка и разделитель — только у CSV, у Excel — `null`.
class ImportTable {
  const ImportTable({
    required this.headers,
    required this.rows,
    this.encoding,
    this.delimiter,
    this.format = TableFileFormat.csv,
  });

  final List<String> headers;
  final List<List<String>> rows;
  final CsvTextEncoding? encoding;
  final String? delimiter;
  final TableFileFormat format;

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
