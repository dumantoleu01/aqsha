import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';

/// Чип категории в карточке оплаты. Подсказанная — с обводкой primary,
/// выбранная — заливка secondaryContainer и лёгкое увеличение (150 мс).
class QuickCategoryChip extends StatelessWidget {
  const QuickCategoryChip({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
    this.colorValue,
    this.suggested = false,
    this.selected = false,
  });

  final String label;
  final IconData icon;
  final int? colorValue;
  final bool suggested;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final Duration duration = AppMotion.of(context, AppMotion.short);
    final Color tint = context.skin.categoryColor(
      colorValue,
      fallback: scheme.onSurfaceVariant,
    );
    final Color border = selected
        ? Colors.transparent
        : suggested
        ? scheme.primary.withValues(alpha: 0.6)
        : scheme.outlineVariant;
    return AnimatedScale(
      scale: selected ? 1.04 : 1,
      duration: duration,
      curve: AppMotion.standard,
      child: AnimatedContainer(
        duration: duration,
        curve: AppMotion.standard,
        height: 30,
        decoration: BoxDecoration(
          color: selected ? scheme.secondaryContainer : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
          border: Border.all(color: border),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(9),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(5, 0, 9, 0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                CircleAvatar(
                  radius: 10,
                  backgroundColor: tint.withValues(alpha: 0.18),
                  child: Icon(icon, size: 13, color: tint),
                ),
                const SizedBox(width: 5),
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: selected ? scheme.onSecondaryContainer : null,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
