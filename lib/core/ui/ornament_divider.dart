import 'package:flutter/material.dart';

import '../theme/skin_context.dart';

/// Тонкий орнамент «Дала» под заголовком экрана: повторяющийся мотив
/// «линия — уголок — линия» акцентом стиля, приглушённо. Годится в
/// `AppBar.bottom`.
class OrnamentDivider extends StatelessWidget implements PreferredSizeWidget {
  const OrnamentDivider({super.key});

  static const double _height = 10;

  @override
  Size get preferredSize => const Size.fromHeight(_height + 4);

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
        child: CustomPaint(
          size: const Size.fromHeight(_height),
          painter: _OrnamentPainter(context.skin.accent.withValues(alpha: 0.6)),
        ),
      ),
    );
  }
}

/// Плитка 16×10 из макета: `M0 5h5l3-3 3 3h5 M8 2v6`.
class _OrnamentPainter extends CustomPainter {
  _OrnamentPainter(this.color);

  final Color color;

  static const double _tile = 16;

  @override
  void paint(Canvas canvas, Size size) {
    final double y = size.height / 2;
    final Path path = Path();
    for (double x = 0; x + _tile <= size.width; x += _tile) {
      path
        ..moveTo(x, y)
        ..lineTo(x + 5, y)
        ..lineTo(x + 8, y - 3)
        ..lineTo(x + 11, y)
        ..lineTo(x + _tile, y)
        ..moveTo(x + 8, y - 3)
        ..lineTo(x + 8, y + 3);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(_OrnamentPainter old) => old.color != color;
}
