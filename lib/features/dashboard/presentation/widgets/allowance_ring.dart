import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';

/// Кольцо «Pop»: дорожка и дуга акцента на долю [share] с [child] в
/// центре. Дуга дорастает до доли за [AppMotion.draw], при «Уменьшить
/// движение» — сразу.
class AllowanceRing extends StatelessWidget {
  const AllowanceRing({
    super.key,
    required this.share,
    required this.child,
    this.size = 180,
    this.stroke = 16,
  });

  /// Заполнение, 0…1.
  final double share;
  final Widget child;
  final double size;
  final double stroke;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: share),
      duration: AppMotion.of(context, AppMotion.draw),
      curve: AppMotion.emphasized,
      builder: (BuildContext context, double v, Widget? center) => CustomPaint(
        painter: AllowanceRingPainter(
          share: v,
          stroke: stroke,
          track: skin.surface2,
          color: skin.accent,
        ),
        child: center,
      ),
      child: SizedBox.square(
        dimension: size,
        child: Padding(
          padding: EdgeInsets.all(stroke + 8),
          child: Center(child: child),
        ),
      ),
    );
  }
}

/// Рисует [AllowanceRing]: дуга от «12 часов» по часовой стрелке.
class AllowanceRingPainter extends CustomPainter {
  AllowanceRingPainter({
    required this.share,
    required this.stroke,
    required this.track,
    required this.color,
  });

  final double share;
  final double stroke;
  final Color track;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = (Offset.zero & size).deflate(stroke / 2);
    final Paint paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, 2 * math.pi, false, paint..color = track);
    if (share <= 0) return;
    canvas.drawArc(
      rect,
      -math.pi / 2,
      2 * math.pi * share.clamp(0, 1),
      false,
      paint..color = color,
    );
  }

  @override
  bool shouldRepaint(AllowanceRingPainter old) =>
      old.share != share ||
      old.stroke != stroke ||
      old.track != track ||
      old.color != color;
}
