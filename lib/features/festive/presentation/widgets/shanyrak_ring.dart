import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../domain/banknote_person.dart';
import 'person_symbol_painter.dart';

/// Шаңырақ-кольцо месяца «Тәуелсіздік»: дуга акцентом на долю [share],
/// внутри — шаңырақ золотом украшения. Дуга дорастает за [AppMotion.draw],
/// при «Уменьшить движение» — сразу.
class ShanyrakRing extends StatelessWidget {
  const ShanyrakRing({super.key, required this.share, this.size = 92});

  /// Заполнение, 0…1.
  final double share;
  final double size;

  @override
  Widget build(BuildContext context) {
    final SkinTokens t = context.skin;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: share.clamp(0, 1)),
      duration: AppMotion.of(context, AppMotion.draw),
      curve: AppMotion.emphasized,
      builder: (BuildContext context, double v, Widget? _) => CustomPaint(
        size: Size.square(size),
        painter: _RingPainter(
          share: v,
          track: t.surface2,
          arc: t.accent,
          ornament: t.ornament,
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.share,
    required this.track,
    required this.arc,
    required this.ornament,
  });

  final double share;
  final Color track;
  final Color arc;
  final Color ornament;

  @override
  void paint(Canvas canvas, Size size) {
    final double stroke = size.shortestSide * 0.085;
    final Rect rect = (Offset.zero & size).deflate(stroke / 2);
    final Paint paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, 2 * math.pi, false, paint..color = track);
    if (share > 0) {
      canvas.drawArc(
        rect,
        -math.pi / 2,
        2 * math.pi * share,
        false,
        paint..color = arc,
      );
    }
    final double inner = size.shortestSide * 0.56;
    canvas
      ..save()
      ..translate((size.width - inner) / 2, (size.height - inner) / 2);
    PersonSymbolPainter(
      symbol: PersonSymbol.shanyrak,
      color: ornament,
      strokeWidth: 1.6,
    ).paint(canvas, Size.square(inner));
    canvas.restore();
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.share != share ||
      old.track != track ||
      old.arc != arc ||
      old.ornament != ornament;
}
