import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_motion.dart';
import 'celebration_image.dart';

/// Объёмный предмет: картинка «дышит» (масштаб 1 → 1,04, наклон ±3°, цикл
/// 2,4 с) и через [swapAfter] меняет состояние [from] → [to] пружиной за
/// 400 мс. При «Уменьшить движение» — сразу [to] и без движения.
class PopObject extends StatefulWidget {
  const PopObject({
    super.key,
    required this.from,
    required this.to,
    this.size = 120,
    this.swapAfter = const Duration(milliseconds: 450),
    this.onSwap,
  });

  final CelebrationImage from;
  final CelebrationImage to;
  final double size;
  final Duration swapAfter;

  /// В момент смены состояния — например, выпустить конфетти.
  final VoidCallback? onSwap;

  @override
  State<PopObject> createState() => _PopObjectState();
}

class _PopObjectState extends State<PopObject> with TickerProviderStateMixin {
  late final AnimationController _breath = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  );
  late final AnimationController _spring = AnimationController(
    vsync: this,
    duration: AppMotion.long,
    value: 1,
  );

  /// Пружина «сжатие → отскок», как `cubic-bezier(.2, 1.6, .35, 1)`.
  static const Curve _bounce = Cubic(0.2, 1.6, 0.35, 1);

  Timer? _swap;
  bool _started = false;
  bool _swapped = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (AppMotion.reduced(context)) {
      _swapped = true;
      return;
    }
    _breath.repeat();
    _swap = Timer(widget.swapAfter, _doSwap);
  }

  void _doSwap() {
    if (!mounted) return;
    setState(() => _swapped = true);
    _spring.forward(from: 0);
    widget.onSwap?.call();
  }

  @override
  void dispose() {
    _swap?.cancel();
    _breath.dispose();
    _spring.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Widget image = Image.asset(
      (_swapped ? widget.to : widget.from).asset,
      width: widget.size,
      height: widget.size,
      gaplessPlayback: true,
      excludeFromSemantics: true,
    );
    return AnimatedBuilder(
      animation: Listenable.merge(<Listenable>[_breath, _spring]),
      builder: (BuildContext context, Widget? child) {
        final double wave = math.sin(_breath.value * 2 * math.pi);
        final double pop = 0.55 + 0.45 * _bounce.transform(_spring.value);
        return Transform.rotate(
          angle: wave * 3 * math.pi / 180,
          child: Transform.scale(
            scale: (1.02 + 0.02 * wave) * pop,
            child: child,
          ),
        );
      },
      child: image,
    );
  }
}
