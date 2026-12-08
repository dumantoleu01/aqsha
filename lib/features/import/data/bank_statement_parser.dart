import 'package:injectable/injectable.dart';

import '../domain/parsed_entry.dart';
import '../domain/statement_parser.dart';
import 'halyk_statement_parser.dart';
import 'kaspi_statement_parser.dart';

/// Выбирает парсер по банку выписки: Halyk узнаётся по БИК и названию,
/// остальное разбирается как Kaspi (у его выписки нет надёжной метки).
@LazySingleton(as: StatementParser)
class BankStatementParser implements StatementParser {
  BankStatementParser();

  static const HalykStatementParser _halyk = HalykStatementParser();
  final KaspiStatementParser _kaspi = KaspiStatementParser();

  @override
  List<ParsedEntry> parse(String text) => HalykStatementParser.recognizes(text)
      ? _halyk.parse(text)
      : _kaspi.parse(text);
}
