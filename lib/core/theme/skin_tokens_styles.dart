import 'package:flutter/material.dart';

import '../ui/category_visuals.dart';
import 'skin_tokens.dart';

const List<FontFeature> _figures = <FontFeature>[
  FontFeature.tabularFigures(),
  FontFeature.liningFigures(),
];

/// Стили текста и формы значков из токенов стиля. Экспортируется вместе с
/// `skin_tokens.dart`.
extension SkinTokensStyles on SkinTokens {
  /// Цвет категории из БД в этом стиле. `null` — [fallback] места вызова;
  /// цвет вне палитры — как есть.
  Color categoryColor(int? value, {required Color fallback}) {
    if (value == null) return fallback;
    final int index = CategoryVisuals.knownColors.indexOf(value);
    return index < 0 ? Color(value) : categoryColors[index];
  }

  /// Сумма в списке: цифры одинаковой ширины.
  TextStyle amount(TextStyle base) =>
      tabularFigures ? base.copyWith(fontFeatures: _figures) : base;

  /// Крупные цифры: шрифт стиля и цифры одинаковой ширины.
  TextStyle display(TextStyle base) {
    if (displayFontFamily == null) return amount(base);
    return base.copyWith(
      fontFamily: displayFontFamily,
      fontFamilyFallback: displayFontFallback,
      fontFeatures: _figures,
    );
  }

  /// Заголовок: шрифт стиля, если стиль пишет им заголовки.
  TextStyle heading(TextStyle base) => displayForHeadings
      ? base.copyWith(
          fontFamily: displayFontFamily,
          fontFamilyFallback: displayFontFallback,
        )
      : base;

  /// Форма значка категории размера [size]; `null` — круг.
  BorderRadius? iconBorderRadius(double size) => _scaled(iconRadius, size / 34);

  /// Форма плитки категории размера [size]; `null` — круг.
  BorderRadius? tileBorderRadius(double size) => _scaled(tileRadius, size / 46);

  static BorderRadius? _scaled(double? radius, double factor) =>
      radius == null ? null : BorderRadius.circular(radius * factor);
}
