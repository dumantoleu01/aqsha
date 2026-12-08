import 'dart:io';

import 'package:aqsha/features/import/data/halyk_statement_parser.dart';
import 'package:aqsha/features/import/domain/parsed_entry.dart';
import 'package:flutter_test/flutter_test.dart';

/// Текст выписки Halyk из тестов ZenPlugins (номера и ФИО изменены).
final String zenmoneyText = File(
  'test/fixtures/statements/halyk_zenmoney.txt',
).readAsStringSync();

void main() {
  const HalykStatementParser parser = HalykStatementParser();

  String row(ParsedEntry e) =>
      '${e.date.toIso8601String().substring(0, 10)} ${e.type.name} '
      '${e.amountMinor} ${e.description}';

  const List<String> expected = <String>[
    '2024-07-16 expense 512900 DIONA SHOP',
    '2024-07-18 expense 813800 GASTRONOM SUPERMARKET',
    '2024-08-08 income 4000000 Зачисление с депозита',
    '2024-08-10 expense 15000 Ежемесячная комиссия за обслуживание карточки',
    '2024-08-14 income 30442600 Поступление перевода',
    '2024-08-14 expense 15000000 Перевод на другую карту',
    '2024-08-14 expense 15000 Комиссия: Перевод на другую карту',
    '2024-08-14 expense 50000000 Перевод на депозит',
    '2024-09-11 expense 2559100 MAGNUM.AF21.KASSA- 2',
    '2024-09-12 expense 804123 NNT*kartina.tv',
  ];

  test('узнаёт выписку Halyk по БИК или названию банка', () {
    expect(HalykStatementParser.recognizes(zenmoneyText), isTrue);
    expect(
      HalykStatementParser.recognizes('АО "Народный Банк Казахстана"'),
      isTrue,
    );
    expect(HalykStatementParser.recognizes('29.06.26\n- 4 000,00 ₸'), isFalse);
  });

  test('строки выписки: место, комиссия отдельно, валюта — в тенге', () {
    expect(parser.parse(zenmoneyText).map(row), expected);
  });

  test('каждая ячейка на своей строке — тот же результат', () {
    final String cells = zenmoneyText
        .replaceAll(' KZT ', '\nKZT\n')
        .replaceAll(' USD ', '\nUSD\n')
        .replaceAllMapped(
          RegExp(r'(\d{2}\.\d{2}\.\d{4}) (\d{2}\.\d{2}\.\d{4}) '),
          (Match m) => '${m[1]}\n${m[2]}\n',
        );
    expect(parser.parse(cells).map(row), expected);
  });

  test('счёт не в тенге — операции не берутся', () {
    final String usd = zenmoneyText.replaceFirst(
      'Валюта счета: KZT',
      'Валюта счета: USD',
    );
    expect(parser.parse(usd), isEmpty);
  });

  test('мультивалютный счёт — только операции в тенге', () {
    final String multi = zenmoneyText
        .replaceFirst('Валюта счета: KZT\n', '')
        .replaceFirst(
          'Номер счета: KZ016010012000000001',
          'Номер счета KZT: KZ016010012000000001\n'
              'Номер счета USD: KZ016010012000000002',
        );
    final List<String> rows = parser.parse(multi).map(row).toList();
    expect(rows, isNot(contains(expected.last)));
    expect(rows, hasLength(expected.length - 1));
  });
}
