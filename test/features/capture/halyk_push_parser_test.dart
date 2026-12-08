import 'package:aqsha/features/capture/data/halyk_push_parser.dart';
import 'package:aqsha/features/import/domain/parsed_entry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const HalykPushParser parser = HalykPushParser();
  final DateTime ts = DateTime(2026, 12, 8, 9, 39);

  String describe(String body) =>
      parser.parse(title: '', content: body, timestamp: ts)!.description;

  group('описание — место или человек, без рекламы и остатка', () {
    test('оплата: текст после суммы до точки', () {
      expect(
        describe(
          '09:39 Оплата *3235 12 934 ₸ MAINSHOP-09. Пользуйтесь Halyk+ и '
          'получайте повышенные бонусы.',
        ),
        'MAINSHOP-09',
      );
      expect(
        describe('13:38 Оплата *3027 2173.00KZT KASSA 4 (AF43) MAGNUM. '
            'Доступно 10288968.81KZT.'),
        'KASSA 4 (AF43) MAGNUM',
      );
      expect(
        describe('Payment *8042 for the amount: 19 158,62 ₸ Платеж QR '
            'KOFEYNYA SIX COFFEE. Available:170 398,11 ₸.'),
        'Платеж QR KOFEYNYA SIX COFFEE',
      );
    });

    test('перевод: имя без комментария', () {
      expect(
        describe('Вы перевели: 450000.00 KZT Даниял К..: Аренда кв209'),
        'Даниял К.',
      );
      expect(describe('Вы получили перевод: 29 000.00 ₸ Елена А.:'), 'Елена А.');
    });

    test('после суммы только карта или остаток → операция до суммы', () {
      expect(describe('Оплата *0550 1490.00 KZT Доступно 21608.77 KZT'), 'Оплата');
      expect(describe('10:50 Перевод 350 000 ₸ с карты *6477'), 'Перевод');
      expect(
        describe('Пополнение в терминале 120000.00KZT, карта *8042.'),
        'Пополнение в терминале',
      );
      expect(
        describe('19:33 Снятие с карты *1064 -2 060 000 ₸.'),
        'Снятие с карты',
      );
    });
  });

  test('бонусы Halyk+ не записываются', () {
    final ParsedEntry? e = parser.parse(
      title: '',
      content: 'Вы получили 41.70 бонусов Halyk+ за транзакцию на сумму '
          '2 085.00 тг.',
      timestamp: ts,
    );
    expect(e, isNull);
  });
}
