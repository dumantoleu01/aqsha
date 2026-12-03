import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';

/// Прогресс мастера: пройденные шаги залиты, текущий «наполняется» по кругу.
class SetupProgress extends StatefulWidget {
  const SetupProgress({super.key, required this.step, required this.total});

  /// Текущий шаг, с нуля.
  final int step;
  final int total;

  @override
  State<SetupProgress> createState() => _SetupProgressState();
}

class _SetupProgressState extends State<SetupProgress>
    with SingleTickerProviderStateMixin {
  /// Цикл подсказки на текущем шаге (как в макете).
  static const Duration cycle = Duration(milliseconds: 3200);

  late final AnimationController _fill = AnimationController(
    vsync: this,
    duration: cycle,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (AppMotion.reduced(context)) {
      _fill
        ..stop()
        ..value = 1;
    } else if (!_fill.isAnimating) {
      _fill.repeat();
    }
  }

  @override
  void dispose() {
    _fill.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Заполнение за первые 70 % цикла, затем пауза.
    final Animation<double> grow = CurvedAnimation(
      parent: _fill,
      curve: const Interval(0, 0.7, curve: AppMotion.standard),
    );
    return Row(
      children: <Widget>[
        for (int i = 0; i < widget.total; i++) ...<Widget>[
          if (i > 0) const SizedBox(width: 6),
          Expanded(
            child: _Segment(
              progress: i < widget.step
                  ? kAlwaysCompleteAnimation
                  : (i == widget.step ? grow : kAlwaysDismissedAnimation),
            ),
          ),
        ],
      ],
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({required this.progress});

  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return AnimatedBuilder(
      animation: progress,
      builder: (BuildContext context, _) => LinearProgressIndicator(
        value: progress.value,
        minHeight: 4,
        borderRadius: BorderRadius.circular(4),
        backgroundColor: scheme.surfaceContainerHighest,
        color: scheme.primary,
      ),
    );
  }
}
