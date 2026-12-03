import 'package:aqsha/features/merchant_rules/domain/merchant_key.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MerchantKey.normalize', () {
    test('пример из контракта', () {
      expect(
        MerchantKey.normalize('MAGNUM Cash&Carry #12'),
        'magnum cash carry 12',
      );
    });

    test('кириллица и казахские буквы сохраняются, регистр понижается', () {
      expect(
        MerchantKey.normalize('Аптека «Әйгерім» Қазақстан'),
        'аптека әйгерім қазақстан',
      );
    });

    test('цифры сохраняются, разделители превращаются в пробел', () {
      expect(MerchantKey.normalize('Small-24/7'), 'small 24 7');
    });

    test('спецсимволы и повторные пробелы схлопываются, края обрезаются', () {
      expect(MerchantKey.normalize('  ***KFC***   Mega!!  '), 'kfc mega');
    });

    test('строка без букв и цифр → пустой ключ', () {
      expect(MerchantKey.normalize(' #&* '), '');
    });
  });
}
