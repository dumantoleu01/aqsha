import 'package:injectable/injectable.dart';

import '../domain/parsed_entry.dart';
import '../domain/parsed_statement.dart';
import '../domain/statement_parser.dart';
import 'freedom_statement_parser.dart';
import 'halyk_statement_parser.dart';
import 'kaspi_card_head.dart';
import 'kaspi_statement_parser.dart';

/// Выбирает парсер по банку выписки: Halyk и Freedom узнаются по названию
/// в шапке (кто назван раньше), остальное разбирается как Kaspi — у его
/// выписки нет надёжной метки. Карты различает только Freedom; у Kaspi —
/// одна карта (цифры и остатки из шапки), у Halyk — одна карта без цифр.
@LazySingleton(as: StatementParser)
class BankStatementParser implements StatementParser {
  BankStatementParser();

  static const HalykStatementParser _halyk = HalykStatementParser();
  static const FreedomStatementParser _freedom = FreedomStatementParser();
  final KaspiStatementParser _kaspi = KaspiStatementParser();

  @override
  ParsedStatement parse(String text) {
    final int? halyk = HalykStatementParser.markerAt(text);
    final int? freedom = FreedomStatementParser.markerAt(text);
    if (halyk != null && (freedom == null || halyk < freedom)) {
      return _single(StatementBank.halyk, _halyk.parse(text));
    }
    if (freedom != null) {
      return ParsedStatement(
        bank: StatementBank.freedom,
        cards: _freedom.parseCards(text),
      );
    }
    final KaspiCardHead head = KaspiCardHead.parse(text);
    return ParsedStatement(
      bank: StatementBank.kaspi,
      cards: <StatementCard>[
        StatementCard(
          lastDigits: head.lastDigits,
          product: head.product,
          balanceMinor: head.closingMinor,
          periodStart: head.periodStart,
          openingMinor: head.openingMinor,
          entries: _kaspi.parse(text),
        ),
      ],
    );
  }

  static ParsedStatement _single(StatementBank bank, List<ParsedEntry> rows) =>
      ParsedStatement(
        bank: bank,
        cards: <StatementCard>[StatementCard(entries: rows)],
      );
}
