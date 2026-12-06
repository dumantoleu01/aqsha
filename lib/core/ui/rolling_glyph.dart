import 'dart:async';

import 'package:flutter/material.dart';

import '../theme/app_motion.dart';

/// Знак суммы, который при смене прокручивается: старый уходит вверх,
/// новый приходит снизу ([AppMotion.long]) с задержкой [delay] — так цифры
/// идут лесенкой. При «Уменьшить движение» — сразу новый.
class RollingGlyph extends StatefulWidget {
  const RollingGlyph({
    super.key,
    required this.char,
    required this.style,
    this.delay = Duration.zero,
  });

  final String char;
  final TextStyle style;
  final Duration delay;

  @override
  State<RollingGlyph> createState() => _RollingGlyphState();
}

class _RollingGlyphState extends State<RollingGlyph>
    with SingleTickerProviderStateMixin {
  /// Создаётся при первой смене знака: большинство знаков не меняется.
  AnimationController? _roll;
  String? _old;
  Timer? _wait;

  AnimationController get _controller => _roll ??= AnimationController(
    vsync: this,
  )..addStatusListener(_onStatus);

  @override
  void didUpdateWidget(RollingGlyph old) {
    super.didUpdateWidget(old);
    if (old.char == widget.char) return;
    final Duration duration = AppMotion.of(context, AppMotion.long);
    _wait?.cancel();
    if (duration == Duration.zero) {
      _old = null;
      return;
    }
    _old = old.char;
    final AnimationController roll = _controller
      ..duration = duration
      ..value = 0;
    _wait = Timer(widget.delay, () {
      if (mounted) roll.forward();
    });
  }

  void _onStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && _old != null) {
      setState(() => _old = null);
    }
  }

  @override
  void dispose() {
    _wait?.cancel();
    _roll?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String? old = _old;
    final AnimationController? roll = _roll;
    final Widget current = Text(widget.char, style: widget.style);
    if (old == null || roll == null) return current;
    return AnimatedBuilder(
      animation: roll,
      builder: (BuildContext context, Widget? child) {
        final double t = AppMotion.emphasized.transform(roll.value);
        return ClipRect(
          child: Stack(
            children: <Widget>[
              FractionalTranslation(
                translation: Offset(0, -t),
                child: Opacity(
                  opacity: 1 - t,
                  child: Text(old, style: widget.style),
                ),
              ),
              FractionalTranslation(
                translation: Offset(0, 1 - t),
                child: Opacity(opacity: t, child: child),
              ),
            ],
          ),
        );
      },
      child: current,
    );
  }
}
