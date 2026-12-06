import 'package:flutter/material.dart';

import '../ui/category_visuals.dart';
import 'app_skin.dart';
import 'skin_category_palette.dart';
import 'skin_palette.dart';
import 'skin_shapes.dart';
import 'skin_tokens.dart';

/// Зелёный seed «Классики» — ассоциация с деньгами.
const Color classicSeedColor = Color(0xFF1B8E5A);

/// Доход в «Классике» — тот же зелёный, что был в виджетах до стилей.
const Color _classicIncome = Color(0xFF2E7D32);

const Color _white = Color(0xFFFFFFFF);

/// Токены стиля [skin] для яркости [brightness] (см. `SkinTokens.of`).
SkinTokens skinTokensOf(AppSkin skin, Brightness brightness) {
  final Brightness actual = skin.brightnessFor(brightness);
  final SkinPalette? p = SkinPalette.of(skin, actual);
  if (p == null) {
    return classicSkinTokens(
      ColorScheme.fromSeed(seedColor: classicSeedColor, brightness: actual),
    );
  }
  final bool dark = actual == Brightness.dark;
  final SkinShape s = skinShapeOf(skin);
  // На светлой — белый текст на акценте, на тёмной — фон экрана.
  final Color onBright = dark ? p.bg : _white;
  return SkinTokens(
    skin: skin,
    brightness: actual,
    bg: p.bg,
    surface: p.surface,
    surface2: p.surface2,
    ink: p.ink,
    muted: p.muted,
    line: p.line,
    accent: p.accent,
    onAccent: onBright,
    accentContainer: softTint(p.accent, p.surface, dark),
    onAccentContainer: deepTint(p.accent, p.ink, dark),
    income: p.income,
    // Расход — цветом текста: в макете красным выделены только ошибки.
    expense: p.ink,
    error: p.error,
    onError: onBright,
    onCategory: onBright,
    shadow: p.shadow,
    ornament: p.ornament ?? p.accent,
    cardRadius: s.card,
    iconRadius: s.icon,
    tileRadius: s.tile,
    controlRadius: s.control,
    cardElevation: dark ? 0 : s.elevation,
    displayFontFamily: s.font,
    displayFontFallback: s.fallback,
    displayForHeadings: s.headings,
    textFontFamily: s.text,
    tabularFigures: true,
    solidTiles: s.solid,
    pillControls: s.pill,
    categoryColors: <Color>[
      for (final int c in SkinCategoryPalette.of(skin, actual)) Color(c),
    ],
  );
}

/// Токены «Классики» из её схемы: ровно те цвета, что были в виджетах.
SkinTokens classicSkinTokens(ColorScheme scheme) {
  return SkinTokens(
    skin: AppSkin.classic,
    brightness: scheme.brightness,
    bg: scheme.surface,
    surface: scheme.surface,
    surface2: scheme.surfaceContainerHighest,
    ink: scheme.onSurface,
    muted: scheme.onSurfaceVariant,
    line: scheme.outlineVariant,
    accent: scheme.primary,
    onAccent: scheme.onPrimary,
    accentContainer: scheme.primaryContainer,
    onAccentContainer: scheme.onPrimaryContainer,
    income: _classicIncome,
    expense: scheme.error,
    error: scheme.error,
    onError: scheme.onError,
    onCategory: _white,
    shadow: scheme.shadow.withValues(alpha: 0),
    ornament: scheme.primary,
    cardRadius: 18,
    iconRadius: null,
    tileRadius: null,
    controlRadius: 14,
    cardElevation: 0,
    displayFontFamily: null,
    displayFontFallback: null,
    displayForHeadings: false,
    textFontFamily: null,
    tabularFigures: false,
    solidTiles: false,
    pillControls: false,
    categoryColors: <Color>[
      for (final int c in CategoryVisuals.knownColors) Color(c),
    ],
  );
}

/// Мягкая подложка цвета [color] (акцент, доход, ошибка): 14 % на светлой,
/// 22 % на тёмной поверхности.
Color softTint(Color color, Color surface, bool dark) =>
    Color.alphaBlend(color.withValues(alpha: dark ? 0.22 : 0.14), surface);

/// Текст на подложке [softTint]: цвет, притемнённый (или осветлённый) к
/// цвету текста — у акцента контраст не ниже 5,9 во всех стилях.
Color deepTint(Color color, Color ink, bool dark) =>
    Color.lerp(color, ink, dark ? 0.45 : 0.55)!;
