import 'parsed_statement.dart';

/// Распознаёт выписку по извлечённому тексту: банк, карты, строки.
abstract interface class StatementParser {
  ParsedStatement parse(String text);
}
