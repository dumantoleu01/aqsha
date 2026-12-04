import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/category_visuals.dart';

/// Выбор значка категории; [selected] — codePoint из БД.
class CategoryIconPicker extends StatelessWidget {
  const CategoryIconPicker({
    super.key,
    required this.selected,
    required this.color,
    required this.onPick,
  });

  final int? selected;
  final Color color;
  final ValueChanged<int> onPick;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: <Widget>[
        for (final IconData icon in CategoryVisuals.icons)
          InkWell(
            onTap: () => onPick(icon.codePoint),
            borderRadius: BorderRadius.circular(24),
            child: CircleAvatar(
              radius: 24,
              backgroundColor: icon.codePoint == selected
                  ? color.withValues(alpha: 0.25)
                  : scheme.surfaceContainerHighest,
              foregroundColor: icon.codePoint == selected
                  ? color
                  : scheme.onSurfaceVariant,
              child: Icon(icon),
            ),
          ),
      ],
    );
  }
}

/// Выбор цвета категории; [selected] — цвет из БД. Цвет не из палитры
/// (у стартовых категорий) показывается первым, чтобы его не потерять.
class CategoryColorPicker extends StatelessWidget {
  const CategoryColorPicker({
    super.key,
    required this.selected,
    required this.onPick,
  });

  final int? selected;
  final ValueChanged<int> onPick;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final int? current = selected;
    final List<int> colors = <int>[
      if (current != null && !CategoryVisuals.colors.contains(current)) current,
      ...CategoryVisuals.colors,
    ];
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: <Widget>[
        for (final int value in colors)
          GestureDetector(
            onTap: () => onPick(value),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                // Свотч — в оттенке стиля; в БД уходит цвет палитры.
                color: skin.categoryColor(
                  value,
                  fallback: Theme.of(context).colorScheme.primary,
                ),
                shape: BoxShape.circle,
                border: value == selected
                    ? Border.all(color: skin.ink, width: 3)
                    : null,
              ),
              child: value == selected
                  ? Icon(Icons.check, color: skin.onCategory, size: 20)
                  : null,
            ),
          ),
      ],
    );
  }
}
