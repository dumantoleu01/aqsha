import 'package:flutter/material.dart';

/// Полоса орнамента «қошқар мүйіз» (бараньи рога): волна с завитком на
/// каждом гребне, повторяется плиткой 24×10. Цвет — украшение стиля.
class HornOrnament extends StatelessWidget {
  const HornOrnament({super.key, required this.color, this.height = 10});

  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: CustomPaint(
        size: Size.fromHeight(height),
        painter: _HornPainter(color),
      ),
    );
  }
}

class _HornPainter extends CustomPainter {
  _HornPainter(this.color);

  final Color color;

  static const double _tile = 24;

  @override
  void paint(Canvas canvas, Size size) {
    final double base = size.height * 0.85;
    final double top = size.height * 0.15;
    final Path path = Path()..moveTo(0, base);
    for (double x = 0; x + _tile <= size.width + 0.1; x += _tile) {
      final double mid = x + _tile / 2;
      path
        ..quadraticBezierTo(x + _tile / 4, top, mid, base * 0.6)
        ..quadraticBezierTo(x + _tile * 3 / 4, top, x + _tile, base);
      // Завитки рогов по обе стороны гребня.
      path
        ..addArc(Rect.fromCircle(center: Offset(mid - 4, base * 0.55), radius: 2), 0, 4.5)
        ..addArc(Rect.fromCircle(center: Offset(mid + 4, base * 0.55), radius: 2), 3.14, 4.5)
        ..moveTo(x + _tile, base);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_HornPainter old) => old.color != color;
}
