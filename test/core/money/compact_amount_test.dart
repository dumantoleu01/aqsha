import 'package:aqsha/core/money/compact_amount.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('кратко: десятые тысяч до 10 000 ₸, дальше целые тысячи', () {
    expect(compactAmount(290000), (
      digits: '2,9',
      scale: CompactScale.thousands,
    ));
    expect(compactAmount(664000), (
      digits: '6,6',
      scale: CompactScale.thousands,
    ));
    expect(compactAmount(300000), (digits: '3', scale: CompactScale.thousands));
    expect(compactAmount(1299000), (
      digits: '13',
      scale: CompactScale.thousands,
    ));
    expect(compactAmount(45000000), (
      digits: '450',
      scale: CompactScale.thousands,
    ));
  });

  test('меньше тысячи — целые тенге; знак не важен', () {
    expect(compactAmount(85050), (digits: '851', scale: CompactScale.none));
    expect(compactAmount(-85000), (digits: '850', scale: CompactScale.none));
  });

  test('округление переходит в следующий разряд', () {
    expect(compactAmount(996000), (
      digits: '10',
      scale: CompactScale.thousands,
    ));
    expect(compactAmount(99960000), (
      digits: '1',
      scale: CompactScale.millions,
    ));
    expect(compactAmount(125000000), (
      digits: '1,3',
      scale: CompactScale.millions,
    ));
    expect(compactAmount(1200000000), (
      digits: '12',
      scale: CompactScale.millions,
    ));
  });
}
