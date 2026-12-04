import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../domain/free_until_payday.dart';

/// Полоса «свободно / платежи до зарплаты»: свободное — акцентом, каждый
/// платёж — своим отрезком приглушённым цветом.
class ObligationsBar extends StatelessWidget {
  const ObligationsBar({super.key, required this.free});

  final FreeUntilPayday free;

  static const double _height = 8;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final int freeTenge = free.freeMinor <= 0 ? 0 : free.freeMinor ~/ 100;
    final List<(int, Color)> parts = <(int, Color)>[
      if (freeTenge > 0) (freeTenge, skin.accent),
      for (final (int i, int a) in free.obligationAmounts.indexed)
        (a ~/ 100, skin.ink.withValues(alpha: i.isEven ? 0.55 : 0.32)),
    ];
    if (parts.isEmpty) parts.add((1, skin.surface2));
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: AppMotion.of(context, AppMotion.draw),
      curve: AppMotion.emphasized,
      builder: (BuildContext context, double t, Widget? child) => Align(
        alignment: Alignment.centerLeft,
        widthFactor: 1,
        child: FractionallySizedBox(widthFactor: t, child: child),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_height / 2),
        child: SizedBox(
          height: _height,
          child: Row(
            spacing: 2,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              for (final (int flex, Color color) in parts)
                Expanded(
                  flex: flex < 1 ? 1 : flex,
                  child: ColoredBox(color: color),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
