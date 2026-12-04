import 'package:flutter/material.dart';

import '../ui/category_visuals.dart';
import 'app_skin.dart';
import 'skin_category_palette.dart';
import 'skin_palette.dart';
import 'skin_tokens.dart';

/// Зелёный seed «Классики» — ассоциация с деньгами.
const Color classicSeedColor = Color(0xFF1B8E5A);

/// Доход в «Классике» — тот же зелёный, что был в виджетах до стилей.
const Color _classicIncome = Color(0xFF2E7D32);

const Color _white = Color(0xFFFFFFFF);

/// Формы и шрифты стиля (из макета: `r`, `icr`, `tiler`, `display`).
typedef _Shape = ({
  double card,
  double? icon,
  double? tile,
  double control,
  double elevation,
  String? font,
  List<String>? fallback,
  bool headings,
  bool solid,
});

const _Shape _tun = (
  card: 18,
  icon: 11,
  tile: 14,
  control: 14,
  elevation: 1,
  font: null,
  fallback: null,
  headings: false,
  solid: false,
);

/// Антиква для крупных цифр и заголовков: Georgia есть на iOS, на Android
/// её заменит системный serif.
const _Shape _dala = (
  card: 16,
  icon: null,
  tile: null,
  control: 12,
  elevation: 1,
  font: 'Georgia',
  fallback: <String>['serif'],
  headings: true,
  solid: false,
);

/// Округлые жирные цифры: Arial Rounded MT Bold есть на iOS; где его нет —
/// системный шрифт.
const _Shape _pop = (
  card: 24,
  icon: 14,
  tile: 16,
  control: 18,
  elevation: 3,
  font: 'Arial Rounded MT Bold',
  fallback: <String>['sans-serif'],
  headings: false,
  solid: true,
);

/// Токены стиля [skin] для яркости [brightness] (см. `SkinTokens.of`).
SkinTokens skinTokensOf(AppSkin skin, Brightness brightness) {
  final SkinPalette? p = SkinPalette.of(skin, brightness);
  if (p == null) {
    return classicSkinTokens(
      ColorScheme.fromSeed(seedColor: classicSeedColor, brightness: brightness),
    );
  }
  final bool dark = brightness == Brightness.dark;
  final _Shape s = switch (skin) {
    AppSkin.dala => _dala,
    AppSkin.pop => _pop,
    AppSkin.tun || AppSkin.classic => _tun,
  };
  // На светлой — белый текст на акценте, на тёмной — фон экрана.
  final Color onBright = dark ? p.bg : _white;
  return SkinTokens(
    skin: skin,
    brightness: brightness,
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
    cardRadius: s.card,
    iconRadius: s.icon,
    tileRadius: s.tile,
    controlRadius: s.control,
    cardElevation: dark ? 0 : s.elevation,
    displayFontFamily: s.font,
    displayFontFallback: s.fallback,
    displayForHeadings: s.headings,
    tabularFigures: true,
    solidTiles: s.solid,
    categoryColors: <Color>[
      for (final int c in SkinCategoryPalette.of(skin, brightness)) Color(c),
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
    cardRadius: 18,
    iconRadius: null,
    tileRadius: null,
    controlRadius: 14,
    cardElevation: 0,
    displayFontFamily: null,
    displayFontFallback: null,
    displayForHeadings: false,
    tabularFigures: false,
    solidTiles: false,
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
