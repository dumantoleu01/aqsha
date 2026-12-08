import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/capture/data/amount_keyword_push_parser.dart';
import 'package:aqsha/features/import/domain/parsed_entry.dart';
import 'package:flutter_test/flutter_test.dart';

/// Общий разбор без привязки к банку.
class _AnyBankParser extends AmountKeywordPushParser {
  const _AnyBankParser();

  @override
  String get bankName => 'Банк';

  @override
  bool supports(String appOrPackage) => true;
}

void main() {
  const AmountKeywordPushParser parser = _AnyBankParser();
  final DateTime ts = DateTime(2026, 12, 8, 9, 39);

  ParsedEntry? parse(String body, {String title = ''}) =>
      parser.parse(title: title, content: body, timestamp: ts);

  void expectEntry(String body, EntryType type, int amountMinor) {
    final ParsedEntry? e = parse(body);
    expect(e, isNotNull, reason: body);
    expect(e!.type, type, reason: body);
    expect(e.amountMinor, amountMinor, reason: body);
  }

  group('сумма', () {
    test('не склеивается с номером карты и временем', () {
      expectEntry(
        '09:39 Оплата *3235 12 934 ₸ MAINSHOP-09. Пользуйтесь Halyk+ и '
        'получайте повышенные бонусы.',
        EntryType.expense,
        1293400,
      );
      expectEntry(
        '19:33 Снятие с карты *1064 -2 060 000 ₸.',
        EntryType.expense,
        206000000,
      );
    });

    test('KZT — тоже тенге, с пробелом и без', () {
      expectEntry(
        'Оплата *0550 1490.00 KZT Доступно 21608.77 KZT',
        EntryType.expense,
        149000,
      );
      expectEntry(
        '15:53 Оплата *0096 86290.00KZT JACK & JONES BOUTIQUE.',
        EntryType.expense,
        8629000,
      );
    });

    test('остаток после «Доступно» суммой не считается', () {
      expect(parse('Ваш баланс 1 000 ₸'), isNull);
      expect(parse('Доступно: 3 566,53 ₸'), isNull);
    });

    test('копейки без округления через double', () {
      expectEntry('Покупка: 1 250,5 ₸ Coffee', EntryType.expense, 125050);
      expectEntry('Покупка: 0,29 ₸ Coffee', EntryType.expense, 29);
    });

    test('разделитель тысяч запятой не превращается в копейки', () {
      expect(parse('Покупка -7,560.00 ₸ SENSILYO'), isNull);
    });
  });

  group('тип', () {
    test('знак перед суммой главнее слов', () {
      expectEntry(
        '18:19 Пополнение карты *8231 +25000.00 KZT.',
        EntryType.income,
        2500000,
      );
      expectEntry('Отмена кешбэка YANDEX.EDA —63,29 ₸', EntryType.expense, 6329);
    });

    test('входящий перевод — доход, исходящий — расход', () {
      expectEntry(
        'Вы получили перевод: 29 000.00 ₸ Имя А.:',
        EntryType.income,
        2900000,
      );
      expectEntry(
        'Вы перевели: 60 000.00 ₸ Имя С..: Аренда',
        EntryType.expense,
        6000000,
      );
      expectEntry('Перевод на карту *3235 8000.00 ₸', EntryType.income, 800000);
      expectEntry(
        'Perevod na kartu **5520 60000.00 KZT Ostatok 67172.00',
        EntryType.income,
        6000000,
      );
    });

    test('слова после суммы (реклама) не меняют тип', () {
      expectEntry(
        'Оплата *1739 3606.20KZT Оплата услуг связи Altel. Пополняйте '
        'депозит и получайте бонусы',
        EntryType.expense,
        360620,
      );
    });

    test('казахский, транслит и английский', () {
      expectEntry('Сатып алу: 3 500 ₸ MAGNUM', EntryType.expense, 350000);
      expectEntry('Толықтыру: 5 000 ₸ Айгүл Б.', EntryType.income, 500000);
      expectEntry(
        'Oplata *4661 12629.00KZT MAGNUM CASH&CARRY AF13. Dostupno '
        '2326998.29KZT. Dostupno 179.6 bonus (+126.29 bonus)',
        EntryType.expense,
        1262900,
      );
      expectEntry(
        'Payment *8042 for the amount: 19 158,62 ₸ Платеж QR KOFEYNYA. '
        'Available:170 398,11 ₸.',
        EntryType.expense,
        1915862,
      );
    });
  });

  group('не записывается', () {
    test('бонусы, коды, напоминания, лимиты', () {
      for (final String body in <String>[
        'Вы получили 41.70 бонусов Halyk+ за транзакцию на сумму 2 085.00 '
            'тг. Доступно 1 629.40 бонусов.',
        'Код 828144. НИКОМУ НЕ СООБЩАЙТЕ КОД! Оплата на сумму 68580.75 KZT.',
        'Напоминаем об оплате счета Сумма счета: 7765 ₸',
        'Выставлен счет к оплате Оплатите 9 221 ₸ до 17 февраля',
        'Превышен лимит на покупки. Лимит: 25 000 ₸',
        'Операция отклонена: покупка 5 000 ₸ MAGNUM',
        '<#>Вы переводите 3 000₸ на Kaspi.kz.  Код:1016 CvKgcikChiJ',
        'Oplata na summu: 6000.00 KZT. Parol: 19255.',
      ]) {
        expect(parse(body), isNull, reason: body);
      }
    });

    test('сумма без слова операции и без знака', () {
      expect(parse('Скидка 2 000 ₸ в Magnum'), isNull);
    });
  });
}
