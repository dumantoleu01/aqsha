import 'package:injectable/injectable.dart';

import '../domain/parsed_entry.dart';
import '../domain/statement_parser.dart';
import 'freedom_statement_parser.dart';
import 'halyk_statement_parser.dart';
import 'kaspi_statement_parser.dart';

/// Выбирает парсер по банку выписки: Halyk и Freedom узнаются по названию
/// в шапке (кто назван раньше), остальное разбирается как Kaspi — у его
/// выписки нет надёжной метки.
@LazySingleton(as: StatementParser)
class BankStatementParser implements StatementParser {
  BankStatementParser();

  static const HalykStatementParser _halyk = HalykStatementParser();
  static const FreedomStatementParser _freedom = FreedomStatementParser();
  final KaspiStatementParser _kaspi = KaspiStatementParser();

  @override
  List<ParsedEntry> parse(String text) {
    final int? halyk = HalykStatementParser.markerAt(text);
    final int? freedom = FreedomStatementParser.markerAt(text);
    if (halyk != null && (freedom == null || halyk < freedom)) {
      return _halyk.parse(text);
    }
    if (freedom != null) return _freedom.parse(text);
    return _kaspi.parse(text);
  }
}
