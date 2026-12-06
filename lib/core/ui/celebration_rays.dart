import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_motion.dart';

/// Лучи за предметом успеха: 20 лучей цветом [color] гаснут к краю,
/// раскрываются за 400 мс и делают оборот за 12 с. При «Уменьшить
/// движение» — неподвижные.
class CelebrationRays extends StatefulWidget {
  const CelebrationRays({super.key, required this.color});

  final Color color;

  @override
  State<CelebrationRays> createState() => _CelebrationRaysState();
}

class _CelebrationRaysState extends State<CelebrationRays>
    with TickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 12),
  );
  late final AnimationController _open = AnimationController(
    vsync: this,
    duration: AppMotion.long,
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (AppMotion.reduced(context)) {
      _open.value = 1;
      return;
    }
    _spin.repeat();
    _open.forward();
  }

  @override
  void dispose() {
    _spin.dispose();
    _open.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge(<Listenable>[_spin, _open]),
      builder: (BuildContext context, Widget? child) => Transform.rotate(
        angle: _spin.value * 2 * math.pi,
        child: Transform.scale(
          scale: 0.3 + 0.7 * AppMotion.emphasized.transform(_open.value),
          child: child,
        ),
      ),
      child: CustomPaint(
        painter: RaysPainter(color: widget.color),
        child: const SizedBox.expand(),
      ),
    );
  }
}

/// Рисует лучи из центра: клинья по 6° через каждые 18°, прозрачные у
/// центра (там предмет) и к краю.
class RaysPainter extends CustomPainter {
  RaysPainter({required this.color});

  final Color color;

  static const int _count = 20;
  static const double _width = 6 * math.pi / 180;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = size.center(Offset.zero);
    final double radius = size.shortestSide / 2;
    final Paint paint = Paint()
      ..shader = RadialGradient(
        colors: <Color>[
          color.withValues(alpha: 0),
          color.withValues(alpha: 0.55),
          color.withValues(alpha: 0),
        ],
        stops: const <double>[0.28, 0.32, 0.93],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    for (int i = 0; i < _count; i++) {
      final double a = i * 2 * math.pi / _count;
      canvas.drawPath(
        Path()
          ..moveTo(center.dx, center.dy)
          ..arcTo(
            Rect.fromCircle(center: center, radius: radius),
            a - _width / 2,
            _width,
            false,
          )
          ..close(),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(RaysPainter old) => old.color != color;
}
