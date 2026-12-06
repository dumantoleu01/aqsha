import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'particle.dart';
import 'particle_field.dart';
import 'scene_kind.dart';

/// Рисует [ParticleField]: снег — белыми кружками, искры — мерцающими
/// точками цвета [sparkColor], конфетти — повёрнутыми прямоугольниками
/// цветов [confettiColors], крошки — белыми точками. Перерисовка — по
/// [repaint] (тикер сцены), без пересборки виджетов.
class ScenePainter extends CustomPainter {
  ScenePainter({
    required this.field,
    required this.sparkColor,
    required this.confettiColors,
    super.repaint,
  });

  final ParticleField field;
  final Color sparkColor;
  final List<Color> confettiColors;

  static const Color _snow = Color(0xFFFFFFFF);

  final Paint _paint = Paint();

  @override
  void paint(Canvas canvas, Size size) {
    final bool snow = field.kind == SceneKind.snow;
    for (final Particle p in field.ambient) {
      _paint.color = snow
          ? _snow.withValues(alpha: 0.85)
          : sparkColor.withValues(alpha: _twinkle(p));
      canvas.drawCircle(p.position, p.size, _paint);
    }
    for (final Particle p in field.bursts) {
      _paintBurst(canvas, p);
    }
  }

  void _paintBurst(Canvas canvas, Particle p) {
    if (p.round) {
      _paint.color = _snow.withValues(alpha: p.fade);
      canvas.drawCircle(p.position, p.size, _paint);
      return;
    }
    final Color color = confettiColors.isEmpty
        ? sparkColor
        : confettiColors[p.colorIndex % confettiColors.length];
    _paint.color = color.withValues(alpha: p.fade);
    canvas
      ..save()
      ..translate(p.position.dx, p.position.dy)
      ..rotate(p.angle)
      ..drawRect(
        Rect.fromCenter(
          center: Offset.zero,
          width: p.size,
          height: p.size / 2,
        ),
        _paint,
      )
      ..restore();
  }

  /// Мерцание искры: 0,35…0,85.
  double _twinkle(Particle p) =>
      0.35 + 0.5 * math.sin(field.time * 1.4 + p.phase).abs();

  @override
  bool shouldRepaint(ScenePainter old) =>
      old.field != field ||
      old.sparkColor != sparkColor ||
      old.confettiColors != confettiColors;
}
