import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_motion.dart';

/// Появление элемента списка «лесенкой»: снизу вверх с проявлением,
/// каждый следующий — с задержкой [AppMotion.stagger].
///
/// Анимация проигрывается один раз — при первом построении элемента.
class StaggeredEntrance extends StatelessWidget {
  const StaggeredEntrance({
    super.key,
    required this.index,
    required this.child,
    this.offset = 14,
  });

  final int index;
  final Widget child;

  /// На сколько пикселей ниже элемент начинает движение.
  final double offset;

  /// Дальше этой позиции задержка не растёт — длинный список не ждёт.
  static const int maxStaggered = 8;

  @override
  Widget build(BuildContext context) {
    final int step = math.min(index, maxStaggered);
    final Duration delay = AppMotion.stagger * step;
    final Duration total = AppMotion.of(context, AppMotion.medium + delay);
    final double start = total == Duration.zero
        ? 0
        : delay.inMicroseconds / total.inMicroseconds;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: total,
      curve: Interval(start, 1, curve: AppMotion.emphasized),
      builder: (BuildContext context, double t, Widget? child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, offset * (1 - t)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}
