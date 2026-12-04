import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';

/// Точки страниц с подписями по краям: «Структура ● ○ Динамика». Тап по
/// подписи или точке — к этой странице.
class PageDots extends StatelessWidget {
  const PageDots({
    super.key,
    required this.labels,
    required this.index,
    required this.onTap,
  });

  final List<String> labels;
  final int index;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TextStyle? base = Theme.of(context).textTheme.labelMedium;
    Widget label(int i) => InkWell(
      onTap: () => onTap(i),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Text(
          labels[i],
          style: base?.copyWith(
            color: i == index ? skin.ink : skin.muted,
            fontWeight: i == index ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          label(0),
          for (int i = 0; i < labels.length; i++)
            Semantics(
              selected: i == index,
              label: labels[i],
              child: AnimatedContainer(
                duration: AppMotion.of(context, AppMotion.short),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: i == index ? 16 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color: i == index ? skin.accent : skin.line,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          label(labels.length - 1),
        ],
      ),
    );
  }
}
