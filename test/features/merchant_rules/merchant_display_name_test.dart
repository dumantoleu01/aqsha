import 'package:aqsha/features/merchant_rules/domain/merchant_display_name.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('ключ → слова с заглавной буквы', () {
    expect(merchantDisplayName('magnum cash carry 12'), 'Magnum Cash Carry 12');
  });

  test('кириллица и казахские буквы', () {
    expect(merchantDisplayName('әйгерім с'), 'Әйгерім С');
  });

  test('пустой ключ → пустая строка', () {
    expect(merchantDisplayName(''), '');
  });
}
