import 'package:flutter/painting.dart';

/// Один знак суммы и его ширина в строке.
typedef AmountGlyph = ({String char, double width});

/// Верхняя кромка цифры в координатах строки — сюда ложится снег.
typedef DigitTop = ({double left, double right, double top});

/// Разметка суммы по знакам: ширина каждого (так их ставит `Row` в
/// `LiveAmount`), базовая линия и верх каждой цифры. Меряется тем же
/// стилем и масштабом текста, что и рисуется.
class AmountLayout {
  AmountLayout._(this.glyphs, this.digitTops, this.baseline, this.height);

  factory AmountLayout.of(String text, TextStyle style, TextScaler scaler) {
    final List<AmountGlyph> glyphs = <AmountGlyph>[];
    final List<DigitTop> tops = <DigitTop>[];
    double x = 0;
    double baseline = 0;
    double height = 0;
    final double capHeight = (style.fontSize ?? 14) * _capShare;
    for (final String char in text.characters) {
      final TextPainter painter = TextPainter(
        text: TextSpan(text: char, style: style),
        textDirection: TextDirection.ltr,
        textScaler: scaler,
      )..layout();
      final double width = painter.width;
      baseline = painter.computeDistanceToActualBaseline(
        TextBaseline.alphabetic,
      );
      height = painter.height;
      if (_isDigit(char)) {
        tops.add((
          left: x,
          right: x + width,
          top: baseline - scaler.scale(capHeight),
        ));
      }
      glyphs.add((char: char, width: width));
      x += width;
      painter.dispose();
    }
    return AmountLayout._(glyphs, tops, baseline, height);
  }

  final List<AmountGlyph> glyphs;
  final List<DigitTop> digitTops;

  /// Базовая линия от верха строки.
  final double baseline;

  /// Высота строки.
  final double height;

  double get width =>
      glyphs.fold<double>(0, (double sum, AmountGlyph g) => sum + g.width);

  /// Высота цифр от кегля: у Inter и системных гротесков ≈ 0,72.
  static const double _capShare = 0.72;

  static bool _isDigit(String char) =>
      char.length == 1 &&
      char.codeUnitAt(0) >= 0x30 &&
      char.codeUnitAt(0) <= 0x39;
}

extension on String {
  /// Знаки строки (у суммы — без составных символов).
  Iterable<String> get characters => runes.map(String.fromCharCode);
}
