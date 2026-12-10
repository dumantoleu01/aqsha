import 'package:aqsha/features/import/data/bank_statement_parser.dart';
import 'package:aqsha/features/import/data/kaspi_card_head.dart';
import 'package:aqsha/features/import/domain/parsed_statement.dart';
import 'package:flutter_test/flutter_test.dart';

import 'bank_transfers_test.dart' show kaspiText;

/// Шапка выписки Kaspi: цифры карты, продукт, период и остатки «Доступно
/// на …» — на начало первого дня (до его операций) и на конец.
void main() {
  test('раскладка приложения (по строкам): всё из шапки и сводки', () {
    const String text = '''
ВЫПИСКА
по Kaspi Gold за период с 30.11.26 по 08.12.26
Имя
Номер карты:
*4444
Доступно на 08.12.26:
+ 20 802,59 ₸
Валюта счета:
теңге
Краткое содержание операций по карте:
Лимит на снятие наличности без комиссии:
Доступно на 30.11.26
+ 1 547,99 ₸
  Остаток зарплатных денег
0,00 ₸
  Пополнения
+ 173 000,00 ₸
Доступно на 08.12.26
+ 20 802,59 ₸
''';
    final KaspiCardHead head = KaspiCardHead.parse(text);
    expect(head.lastDigits, '4444');
    expect(head.product, 'Kaspi Gold');
    expect(head.periodStart, DateTime(2026, 11, 30));
    expect(head.openingMinor, 154799);
    expect(head.closingMinor, 2080259);
  });

  test('раскладка в одну строку (pdf.js / pdftotext)', () {
    const String text =
        'по Kaspi Gold за период с 01.12.2026 по 31.12.2026\n'
        'Иванов    Номер карты:     *4321\n'
        'Доступно на 01.12.2026     - 1 200,50 ₸   Остаток зарплатных денег 0,00 ₸\n'
        'Доступно на 31.12.2026     + 300,00 ₸\n';
    final KaspiCardHead head = KaspiCardHead.parse(text);
    expect(head.lastDigits, '4321');
    expect(head.periodStart, DateTime(2026, 12));
    expect(head.openingMinor, -120050);
    expect(head.closingMinor, 30000);
  });

  test('по-казахски: «ж. қолжетімді», без периода — по двум датам', () {
    const String text = '''
29.05.26ж. қолжетімді:
+ 244,69 ₸
29.06.26ж. қолжетімді:
+ 1 000,00 ₸
''';
    final KaspiCardHead head = KaspiCardHead.parse(text);
    expect(head.periodStart, DateTime(2026, 5, 29));
    expect(head.openingMinor, 24469);
    expect(head.closingMinor, 100000);
  });

  test('одна дата без периода — не угадываем, начало это или конец', () {
    final KaspiCardHead head = KaspiCardHead.parse(
      '29.05.26ж. қолжетімді:\n+ 244,69 ₸\n',
    );
    expect(head.periodStart, isNull);
    expect(head.openingMinor, isNull);
    expect(head.closingMinor, isNull);
  });

  test('шапки нет — всё пусто', () {
    final KaspiCardHead head = KaspiCardHead.parse('08.12.26\n- 200,00 ₸\n');
    expect(head.lastDigits, isNull);
    expect(head.product, isNull);
    expect(head.periodStart, isNull);
    expect(head.openingMinor, isNull);
    expect(head.closingMinor, isNull);
  });

  test('выписка Kaspi — одна карта с цифрами, остатками и строками', () {
    final ParsedStatement s = BankStatementParser().parse(kaspiText);
    expect(s.bank, StatementBank.kaspi);
    expect(s.cards, hasLength(1));
    final StatementCard card = s.cards.single;
    expect(card.lastDigits, '4444');
    expect(card.product, 'Kaspi Gold');
    expect(card.balanceMinor, 2080259);
    expect(card.openingMinor, 154799);
    expect(card.periodStart, DateTime(2026, 11, 30));
    expect(card.entries, isNotEmpty);
  });
}
