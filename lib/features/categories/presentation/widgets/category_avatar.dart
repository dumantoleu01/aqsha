import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/category_visuals.dart';

/// Значок категории: цвет категории в оттенке стиля на прозрачной подложке.
/// Форма — из стиля: круг или скруглённый квадрат.
///
/// [tile] — плитка выбора категории: у стиля с «плотными плитками» (Pop)
/// залита цветом категории, значок контрастный.
class CategoryAvatar extends StatelessWidget {
  const CategoryAvatar({
    super.key,
    required this.iconCodePoint,
    required this.colorValue,
    this.size = 38,
    this.iconSize,
    this.fallback,
    this.tile = false,
    this.icon,
  });

  final int? iconCodePoint;
  final int? colorValue;
  final double size;

  /// Размер значка; по умолчанию — 52 % от [size].
  final double? iconSize;

  /// Цвет категории без цвета; по умолчанию — `outline` схемы.
  final Color? fallback;
  final bool tile;

  /// Свой значок вместо значка категории (например, у перевода).
  final IconData? icon;

  /// Непрозрачность подложки (как в макете — 18 %).
  static const double tintAlpha = 0.18;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final Color color = skin.categoryColor(
      colorValue,
      fallback: fallback ?? Theme.of(context).colorScheme.outline,
    );
    final bool solid = tile && skin.solidTiles;
    final BorderRadius? radius = tile
        ? skin.tileBorderRadius(size)
        : skin.iconBorderRadius(size);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: radius == null ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: radius,
        color: solid ? color : color.withValues(alpha: tintAlpha),
      ),
      child: Icon(
        icon ?? CategoryVisuals.iconFromCodePoint(iconCodePoint),
        size: iconSize ?? size * 0.52,
        color: solid ? skin.onCategory : color,
      ),
    );
  }
}
