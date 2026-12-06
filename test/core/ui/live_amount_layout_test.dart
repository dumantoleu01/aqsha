import 'package:aqsha/core/scene/snow_caps.dart';
import 'package:aqsha/core/ui/live_amount_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const TextStyle style = TextStyle(fontSize: 40, height: 1.15);

  test('места цифр: по одному на цифру, слева направо, без пробелов и ₸', () {
    final AmountLayout layout = AmountLayout.of(
      '1 500 ₸',
      style,
      TextScaler.noScaling,
    );

    expect(layout.glyphs, hasLength(7));
    expect(layout.digitTops, hasLength(4));
    double left = -1;
    for (final DigitTop d in layout.digitTops) {
      expect(d.left, greaterThan(left));
      expect(d.right, greaterThan(d.left));
      expect(d.top, greaterThan(0));
      expect(d.top, lessThan(layout.baseline));
      left = d.left;
    }
    // Ширина строки — сумма ширин знаков (так их ставит Row).
    expect(
      layout.width,
      closeTo(
        layout.glyphs.fold<double>(0, (double a, AmountGlyph g) => a + g.width),
        0.001,
      ),
    );
  });

  test('крупный текст: места цифр растут вместе с масштабом', () {
    final AmountLayout normal = AmountLayout.of('42', style, TextScaler.noScaling);
    final AmountLayout big = AmountLayout.of(
      '42',
      style,
      const TextScaler.linear(1.5),
    );
    expect(big.width, closeTo(normal.width * 1.5, 1));
    expect(big.digitTops.last.right, greaterThan(normal.digitTops.last.right));
  });

  test('снег копится 30 секунд сцены, потом шапка полная', () {
    expect(snowCapLevel(0), 0);
    expect(snowCapLevel(15), closeTo(0.5, 0.001));
    expect(snowCapLevel(30), 1);
    expect(snowCapLevel(300), 1);
    expect(snowCapLevel(-1), 0);
  });

  test('толщина шапки — 17 % кегля при полном снеге', () {
    expect(snowCapThickness(fontSize: 40, level: 1), closeTo(6.8, 0.01));
    expect(snowCapThickness(fontSize: 40, level: 0.5), closeTo(3.4, 0.01));
  });
}
