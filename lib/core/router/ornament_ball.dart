import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../scene/live_effects_cubit.dart';

/// Ёлочный шар «Жаңа жыл» вместо круглой «+»: объёмная заливка цветом
/// [color] с бликом слева сверху и тенью [shadows].
ShapeDecoration ornamentBallDecoration(
  Color color, {
  List<BoxShadow>? shadows,
}) => ShapeDecoration(
  shape: const CircleBorder(),
  shadows: shadows,
  gradient: RadialGradient(
    center: const Alignment(-0.35, -0.45),
    radius: 0.95,
    colors: <Color>[
      Color.lerp(color, Colors.white, 0.55)!,
      color,
      Color.lerp(color, Colors.black, 0.28)!,
    ],
    stops: const <double>[0, 0.45, 1],
  ),
);

/// Шар висит на «петельке» и покачивается ±4° (цикл 3 с), пока «Живые
/// эффекты» включены и движение не уменьшено; [cap] — цвет петельки,
/// [capTop] — где её верх от верха [child].
class OrnamentBallSwing extends StatefulWidget {
  const OrnamentBallSwing({
    super.key,
    required this.child,
    required this.cap,
    this.capTop = -5,
  });

  final Widget child;
  final Color cap;
  final double capTop;

  @override
  State<OrnamentBallSwing> createState() => _OrnamentBallSwingState();
}

class _OrnamentBallSwingState extends State<OrnamentBallSwing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _swing = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
    value: 0.5,
  );

  bool _moving = false;

  /// Качание запускается и останавливается после кадра, не во время сборки.
  void _sync() {
    if (!mounted) return;
    if (_moving && !_swing.isAnimating) {
      _swing.repeat(reverse: true);
    } else if (!_moving && _swing.isAnimating) {
      _swing
        ..stop()
        ..value = 0.5;
    }
  }

  @override
  void dispose() {
    _swing.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _moving = ambientMotionOf(context);
    WidgetsBinding.instance.addPostFrameCallback((_) => _sync());
    final Widget ball = Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: <Widget>[
        widget.child,
        Positioned(
          top: widget.capTop,
          child: Container(
            width: 14,
            height: 8,
            decoration: BoxDecoration(
              color: widget.cap,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(3),
                bottom: Radius.circular(1),
              ),
            ),
          ),
        ),
      ],
    );
    return AnimatedBuilder(
      animation: _swing,
      builder: (BuildContext context, Widget? child) => Transform.rotate(
        alignment: const Alignment(0, -1.4),
        angle:
            (Curves.easeInOut.transform(_swing.value) - 0.5) *
            8 *
            math.pi /
            180,
        child: child,
      ),
      child: ball,
    );
  }
}
