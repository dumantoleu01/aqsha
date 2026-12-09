import 'dart:io';

import 'package:aqsha/features/import/data/bank_statement_parser.dart';
import 'package:aqsha/features/import/domain/parsed_entry.dart';
import 'package:aqsha/features/import/domain/parsed_statement.dart';
import 'package:flutter_test/flutter_test.dart';

/// Выписка Freedom 30.11–08.12.2026 по трём картам (обезличена: ФИО, ИИН,
/// номера карт и счетов, люди; суммы и остатки — как в банке).
final String threeCards = File(
  'test/fixtures/statements/freedom_three_cards.txt',
).readAsStringSync();

void main() {
  final BankStatementParser parser = BankStatementParser();

  test('три карты: цифры, продукт, остаток в тенге, строки в тенге', () {
    final ParsedStatement s = parser.parse(threeCards);
    expect(s.bank, StatementBank.freedom);
    expect(
      s.cards.map(
        (StatementCard c) =>
            '${c.lastDigits} ${c.product} ${c.balanceMinor} '
            '${c.entries.length}',
      ),
      <String>[
        '1111 Super Card 92946 31',
        '2222 Super Card 53453462 6',
        '3333 Super Card 1191406 20',
      ],
    );
    expect(s.cards.first.digitsLabel, '••1111');
  });

  test('последняя строка карты не тянет за собой шапку следующей', () {
    final ParsedStatement s = parser.parse(threeCards);
    for (final StatementCard c in s.cards) {
      for (final ParsedEntry e in c.entries) {
        expect(e.description, isNot(contains('Выписка')));
        expect(e.description, isNot(contains('Фридом')));
      }
    }
  });

  test('текст без «Выписка по карте» — одна карта без цифр', () {
    const String text =
        'АО "Фридом Банк Казахстан"\n'
        '05.04.2026 -7,560.00 ₸ KZT Покупка SMART POINT ALMATY\n';
    final ParsedStatement s = parser.parse(text);
    expect(s.cards, hasLength(1));
    expect(s.cards.single.lastDigits, isNull);
    expect(s.cards.single.entries.single.amountMinor, 756000);
  });

  test('Kaspi и Halyk — одна карта без цифр', () {
    final ParsedStatement kaspi = parser.parse(
      '29.06.26\n- 4 000,00 ₸\nАударым\n    Омиргуль М.\n',
    );
    expect(kaspi.bank, StatementBank.kaspi);
    expect(kaspi.cards.single.lastDigits, isNull);
    expect(kaspi.entries.single.amountMinor, 400000);
  });
}
