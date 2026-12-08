import 'dart:io';

import 'package:aqsha/features/import/data/bank_statement_parser.dart';
import 'package:aqsha/features/import/data/freedom_statement_parser.dart';
import 'package:aqsha/features/import/domain/parsed_entry.dart';
import 'package:flutter_test/flutter_test.dart';

/// Текст выписки Freedom из тестов ZenPlugins (2026, номера и ФИО изменены).
final String zenmoneyText = File(
  'test/fixtures/statements/freedom_zenmoney.txt',
).readAsStringSync();

void main() {
  const FreedomStatementParser parser = FreedomStatementParser();

  String row(ParsedEntry e) =>
      '${e.date.toIso8601String().substring(0, 10)} ${e.type.name} '
      '${e.amountMinor} ${e.description}';

  test('узнаёт выписку Freedom по шапке', () {
    expect(FreedomStatementParser.recognizes(zenmoneyText), isTrue);
    expect(
      FreedomStatementParser.recognizes('29.06.26\n- 4 000,00 ₸'),
      isFalse,
    );
  });

  test('строки: знак, тысячи через запятую, только тенге', () {
    expect(parser.parse(zenmoneyText).map(row), <String>[
      '2026-04-05 expense 756000 SENSILYO COFFEE HOUSE ALMATY KZ',
      '2026-04-04 income 50000000 Перевод с карты на карту',
      '2026-04-05 income 2000000 Плательщик:Иван Иванов Получатель:Иван Иванов '
          'Назначение: Выплата вклада по Договору № KZ00000B000000002KZT от '
          '02.03.2026. Вкладчик: Иван Иванов',
      '2026-03-30 expense 150000 SMART POINT ALMATY Almaty KZ',
      '2026-07-01 income 19 Пополнение',
      '2026-03-05 expense 10000 Между своими счетами',
    ]);
  });

  test('каждая ячейка на своей строке — тот же результат', () {
    final String cells = zenmoneyText.replaceAll(' ₸ KZT ', '\n₸\nKZT\n');
    expect(parser.parse(cells), hasLength(6));
  });

  test('BankStatementParser отдаёт выписку Freedom её парсеру', () {
    expect(BankStatementParser().parse(zenmoneyText), hasLength(6));
  });

  test('банк в деталях перевода не путает выбор', () {
    final String withHalyk = zenmoneyText.replaceFirst(
      'Перевод с карты на карту',
      'Перевод в АО "Народный Банк Казахстана"',
    );
    expect(BankStatementParser().parse(withHalyk), hasLength(6));
  });
}
