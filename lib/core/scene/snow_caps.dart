import 'package:flutter/rendering.dart';

import '../ui/live_amount_layout.dart';

/// За сколько секунд сцены шапка снега на цифрах становится полной.
const double snowCapFullSeconds = 30;

/// Сколько снега лежит на цифрах через [seconds] секунд сцены после
/// последнего стряхивания: 0…1.
double snowCapLevel(double seconds) =>
    (seconds / snowCapFullSeconds).clamp(0.0, 1.0);

/// Толщина шапки для кегля [fontSize] при уровне [level]: полная — 17 %.
double snowCapThickness({required double fontSize, required double level}) =>
    fontSize * 0.17 * level;

/// Рисует снежные шапки на верхней кромке цифр [tops]: белый сугроб с
/// голубой кромкой снизу (чтобы он читался на белых цифрах).
class SnowCapsPainter extends CustomPainter {
  SnowCapsPainter({required this.tops, required this.thickness, super.repaint});

  final List<DigitTop> tops;

  /// Возвращает толщину шапки на этот кадр (растёт со временем сцены).
  final double Function() thickness;

  static const Color _snow = Color(0xFFFFFFFF);
  static const Color _rim = Color(0xF28CB9FF);

  @override
  void paint(Canvas canvas, Size size) {
    final double h = thickness();
    if (h < 0.3) return;
    final Paint fill = Paint()..color = _snow;
    final Paint rim = Paint()
      ..color = _rim
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (final DigitTop d in tops) {
      canvas
        ..drawPath(_cap(d, h), fill)
        ..drawPath(_underside(d, h), rim);
    }
  }

  /// Сугроб: выше всего посередине цифры, свисает за края на 1 px.
  static Path _cap(DigitTop d, double h) {
    final double mid = (d.left + d.right) / 2;
    final double y = d.top;
    return Path()
      ..moveTo(d.left - 1, y + h * 0.3)
      ..quadraticBezierTo(d.left - 1, y - h * 0.2, d.left + 3, y - h * 0.55)
      ..quadraticBezierTo(mid, y - h * 1.5, d.right - 3, y - h * 0.55)
      ..quadraticBezierTo(d.right + 1, y - h * 0.2, d.right + 1, y + h * 0.3)
      ..quadraticBezierTo(mid, y + h * 0.05, d.left - 1, y + h * 0.3)
      ..close();
  }

  static Path _underside(DigitTop d, double h) {
    final double mid = (d.left + d.right) / 2;
    return Path()
      ..moveTo(d.left - 1, d.top + h * 0.3)
      ..quadraticBezierTo(mid, d.top + h * 0.05, d.right + 1, d.top + h * 0.3);
  }

  @override
  bool shouldRepaint(SnowCapsPainter old) =>
      old.tops != tops || old.thickness != thickness;
}
