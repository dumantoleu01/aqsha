import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';

/// Кольцо «Pop» (и общего бюджета в «Отчётах»): дорожка и дуга на долю
/// [share] с [child] в центре; [marker] — риска темпа. Дуга дорастает до
/// доли за [AppMotion.draw], при «Уменьшить движение» — сразу.
class AllowanceRing extends StatelessWidget {
  const AllowanceRing({
    super.key,
    required this.share,
    required this.child,
    this.size = 180,
    this.stroke = 16,
    this.color,
    this.marker,
  });

  /// Заполнение, 0…1.
  final double share;
  final Widget child;
  final double size;
  final double stroke;

  /// Цвет дуги; по умолчанию — акцент стиля.
  final Color? color;

  /// Где риска на кольце (доля от «12 часов»), `null` — без риски.
  final double? marker;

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
          color: color ?? skin.accent,
          marker: marker,
          markerColor: skin.ink,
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
    this.marker,
    this.markerColor,
  });

  final double share;
  final double stroke;
  final Color track;
  final Color color;
  final double? marker;
  final Color? markerColor;

  @override
  void paint(Canvas canvas, Size size) {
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
        2 * math.pi * share.clamp(0, 1),
        false,
        paint..color = color,
      );
    }
    _paintMarker(canvas, size);
  }

  /// Риска поперёк дорожки, чуть длиннее её толщины.
  void _paintMarker(Canvas canvas, Size size) {
    final double? at = marker;
    final Color? ink = markerColor;
    if (at == null || ink == null) return;
    final double angle = 2 * math.pi * at.clamp(0, 1) - math.pi / 2;
    final Offset center = size.center(Offset.zero);
    final double mid = size.shortestSide / 2 - stroke / 2;
    Offset at0(double r) =>
        center + Offset(math.cos(angle) * r, math.sin(angle) * r);
    canvas.drawLine(
      at0(mid - stroke * 0.8),
      at0(mid + stroke * 0.8),
      Paint()
        ..color = ink
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(AllowanceRingPainter old) =>
      old.share != share ||
      old.stroke != stroke ||
      old.track != track ||
      old.color != color ||
      old.marker != marker ||
      old.markerColor != markerColor;
}
