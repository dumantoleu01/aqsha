import 'dart:math' as math;
import 'dart:ui' show PathMetric, Tangent;

import 'package:flutter/material.dart';

import '../../../../core/scene/scene_scope.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/garland.dart';

/// Гирлянда «Жаңа жыл» вместо линии темпа: провод тремя провисами и
/// лампочка на каждый день месяца. Горящие мерцают по очереди (цикл 1,6 с)
/// на кадрах сцены — своего тикера нет; без сцены или при «Уменьшить
/// движение» — горят ровно.
class GarlandView extends StatelessWidget {
  const GarlandView({super.key, required this.bulbs, this.height = 56});

  final List<Bulb> bulbs;
  final double height;

  @override
  Widget build(BuildContext context) {
    final SkinTokens t = context.skin;
    final SceneScope? scene = SceneScope.maybeOf(context);
    final bool moving = scene != null && !scene.still;
    return Semantics(
      image: true,
      label: AppLocalizations.of(context).garlandLabel,
      child: CustomPaint(
        size: Size.fromHeight(height),
        painter: GarlandPainter(
          bulbs: bulbs,
          colors: <Color>[
            t.accent,
            t.income,
            t.categoryColors[1],
            t.categoryColors[3],
          ],
          over: t.error,
          unlit: t.surface2,
          wire: t.muted,
          time: moving ? () => scene.handle.time : null,
          repaint: moving ? scene.handle.frame : null,
        ),
      ),
    );
  }
}

/// Рисует [GarlandView]; [time] — время сцены для мерцания, `null` — ровно.
class GarlandPainter extends CustomPainter {
  GarlandPainter({
    required this.bulbs,
    required this.colors,
    required this.over,
    required this.unlit,
    required this.wire,
    this.time,
    super.repaint,
  });

  final List<Bulb> bulbs;
  final List<Color> colors;
  final Color over;
  final Color unlit;
  final Color wire;
  final double Function()? time;

  static const double _radius = 4.2;

  @override
  void paint(Canvas canvas, Size size) {
    final Path path = _wire(size);
    canvas.drawPath(path, _stroke(wire.withValues(alpha: 0.7), 1.4));
    final PathMetric m = path.computeMetrics().first;
    for (int i = 0; i < bulbs.length; i++) {
      final Tangent? at = m.getTangentForOffset(
        m.length * (i + 0.5) / bulbs.length,
      );
      if (at == null) continue;
      final Offset c = at.position + const Offset(0, 6);
      canvas.drawLine(at.position, c, _stroke(wire, 2));
      _bulb(canvas, c, i);
    }
  }

  void _bulb(Canvas canvas, Offset c, int i) {
    final Bulb bulb = bulbs[i];
    if (bulb == Bulb.unlit) {
      canvas
        ..drawCircle(c, _radius, Paint()..color = unlit)
        ..drawCircle(c, _radius, _stroke(wire.withValues(alpha: 0.5), 1));
      return;
    }
    final Color color = bulb == Bulb.over ? over : colors[i % colors.length];
    final double glow = _twinkle(i);
    canvas
      ..drawCircle(
        c,
        _radius + 3,
        Paint()
          ..color = color.withValues(alpha: 0.35 * glow)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
      )
      ..drawCircle(c, _radius, Paint()..color = color.withValues(alpha: glow));
  }

  /// 0,55…1 по очереди вдоль гирлянды; без времени — 1.
  double _twinkle(int i) {
    final double? now = time?.call();
    if (now == null) return 1;
    return 0.55 +
        0.45 * (0.5 + 0.5 * math.sin(now * 2 * math.pi / 1.6 - i * 0.7));
  }

  /// Три провиса провода: сверху у краёв, ниже всего посередине каждого.
  static Path _wire(Size size) {
    const double top = 6;
    final double sag = size.height - top - 14;
    final Path path = Path()..moveTo(0, top);
    for (int k = 0; k < 3; k++) {
      final double x0 = size.width * k / 3;
      final double x1 = size.width * (k + 1) / 3;
      path.quadraticBezierTo((x0 + x1) / 2, top + 2 * sag, x1, top);
    }
    return path;
  }

  static Paint _stroke(Color color, double width) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeCap = StrokeCap.round;

  @override
  bool shouldRepaint(GarlandPainter old) =>
      old.bulbs != bulbs ||
      old.colors != colors ||
      old.over != over ||
      old.unlit != unlit ||
      old.wire != wire ||
      (old.time == null) != (time == null);
}
