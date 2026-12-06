import 'package:flutter/material.dart';

import '../ui/category_visuals.dart';
import 'app_skin.dart';
import 'skin_tokens_catalog.dart';
import 'skin_tokens_lerp.dart';

export 'skin_tokens_styles.dart';

/// Токены стиля ([AppSkin] × яркость): цвета, формы, шрифты и цвета
/// категорий. Лежат в теме как `ThemeExtension`, поэтому при смене стиля
/// или яркости плавно перетекают вместе с ней. Виджеты берут их через
/// `context.skin`; стили текста и формы значков — в `skin_tokens_styles`.
@immutable
class SkinTokens extends ThemeExtension<SkinTokens> {
  const SkinTokens({
    required this.skin,
    required this.brightness,
    required this.bg,
    required this.surface,
    required this.surface2,
    required this.ink,
    required this.muted,
    required this.line,
    required this.accent,
    required this.onAccent,
    required this.accentContainer,
    required this.onAccentContainer,
    required this.income,
    required this.expense,
    required this.error,
    required this.onError,
    required this.onCategory,
    required this.shadow,
    required this.ornament,
    required this.cardRadius,
    required this.iconRadius,
    required this.tileRadius,
    required this.controlRadius,
    required this.cardElevation,
    required this.displayFontFamily,
    required this.displayFontFallback,
    required this.displayForHeadings,
    required this.textFontFamily,
    required this.tabularFigures,
    required this.solidTiles,
    required this.pillControls,
    required this.categoryColors,
  });

  /// Токены стиля [skin] для яркости [brightness] (у всегда тёмных стилей —
  /// тёмные при любой).
  factory SkinTokens.of(AppSkin skin, Brightness brightness) =>
      skinTokensOf(skin, brightness);

  final AppSkin skin;

  /// Яркость, в которой стиль на самом деле нарисован.
  final Brightness brightness;

  /// Фон экрана.
  final Color bg;

  /// Карточки, навбар, листы.
  final Color surface;

  /// Подложки: дорожки прогресса, поля, плашки.
  final Color surface2;

  /// Основной текст и подписи.
  final Color ink;
  final Color muted;

  /// Разделители и рамки.
  final Color line;

  final Color accent;
  final Color onAccent;
  final Color accentContainer;
  final Color onAccentContainer;

  /// Суммы доходов и расходов.
  final Color income;
  final Color expense;

  final Color error;
  final Color onError;

  /// Значок на плитке, залитой цветом категории.
  final Color onCategory;

  /// Тень карточки (в тёмной теме — прозрачная).
  final Color shadow;

  /// Украшения: орнамент, гирлянда, искры, лучи. Не для текста.
  final Color ornament;

  final double cardRadius;

  /// Радиус значка категории размером 34; `null` — круг.
  final double? iconRadius;

  /// Радиус плитки категории (выбор категории) размером 46; `null` — круг.
  final double? tileRadius;

  /// Кнопки, поля, сегменты.
  final double controlRadius;
  final double cardElevation;

  /// Шрифт крупных цифр (и заголовков, если [displayForHeadings]);
  /// `null` — системный.
  final String? displayFontFamily;
  final List<String>? displayFontFallback;
  final bool displayForHeadings;

  /// Шрифт всего текста; `null` — системный.
  final String? textFontFamily;

  /// Цифры одинаковой ширины в суммах.
  final bool tabularFigures;

  /// Плитки категорий залиты цветом (а не прозрачной подложкой).
  final bool solidTiles;

  /// Кнопки и сегменты — «таблетки» (поля ввода — с радиусом стиля).
  final bool pillControls;

  /// Палитра категорий, индекс в индекс с [CategoryVisuals.knownColors].
  final List<Color> categoryColors;

  @override
  SkinTokens copyWith({
    Color? bg,
    Color? surface,
    Color? accent,
    Color? income,
    Color? expense,
  }) => SkinTokens(
    skin: skin,
    brightness: brightness,
    bg: bg ?? this.bg,
    surface: surface ?? this.surface,
    surface2: surface2,
    ink: ink,
    muted: muted,
    line: line,
    accent: accent ?? this.accent,
    onAccent: onAccent,
    accentContainer: accentContainer,
    onAccentContainer: onAccentContainer,
    income: income ?? this.income,
    expense: expense ?? this.expense,
    error: error,
    onError: onError,
    onCategory: onCategory,
    shadow: shadow,
    ornament: ornament,
    cardRadius: cardRadius,
    iconRadius: iconRadius,
    tileRadius: tileRadius,
    controlRadius: controlRadius,
    cardElevation: cardElevation,
    displayFontFamily: displayFontFamily,
    displayFontFallback: displayFontFallback,
    displayForHeadings: displayForHeadings,
    textFontFamily: textFontFamily,
    tabularFigures: tabularFigures,
    solidTiles: solidTiles,
    pillControls: pillControls,
    categoryColors: categoryColors,
  );

  /// Цвета и числа смешиваются; стиль, формы-круги и шрифты переключаются
  /// на середине перехода.
  @override
  SkinTokens lerp(covariant ThemeExtension<SkinTokens>? other, double t) =>
      other is SkinTokens ? lerpSkinTokens(this, other, t) : this;
}
