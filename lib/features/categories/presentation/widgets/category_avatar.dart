import 'package:flutter/material.dart';

import '../../../../core/ui/category_visuals.dart';

/// Круглая иконка категории: цвет категории на прозрачной подложке.
class CategoryAvatar extends StatelessWidget {
  const CategoryAvatar({
    super.key,
    required this.iconCodePoint,
    required this.colorValue,
    this.size = 38,
  });

  final int? iconCodePoint;
  final int? colorValue;
  final double size;

  /// Непрозрачность подложки (как в макете — 18 %).
  static const double tintAlpha = 0.18;

  @override
  Widget build(BuildContext context) {
    final Color color = CategoryVisuals.colorFrom(
      colorValue,
      fallback: Theme.of(context).colorScheme.outline,
    );
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: tintAlpha),
      ),
      child: Icon(
        CategoryVisuals.iconFromCodePoint(iconCodePoint),
        size: size * 0.52,
        color: color,
      ),
    );
  }
}
