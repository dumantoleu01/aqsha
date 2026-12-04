import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

import '../ui/category_visuals.dart';
import 'app_skin.dart';
import 'skin_tokens_catalog.dart';

/// Токены стиля ([AppSkin] × яркость): цвета, формы, шрифт цифр и цвета
/// категорий. Лежат в теме как `ThemeExtension`, поэтому при смене стиля
/// или яркости плавно перетекают вместе с ней. Виджеты берут их через
/// `context.skin`.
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
    required this.cardRadius,
    required this.iconRadius,
    required this.tileRadius,
    required this.controlRadius,
    required this.cardElevation,
    required this.displayFontFamily,
    required this.displayFontFallback,
    required this.displayForHeadings,
    required this.tabularFigures,
    required this.solidTiles,
    required this.categoryColors,
  });

  /// Токены стиля [skin] для яркости [brightness].
  factory SkinTokens.of(AppSkin skin, Brightness brightness) =>
      skinTokensOf(skin, brightness);

  final AppSkin skin;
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

  /// Цифры одинаковой ширины в суммах.
  final bool tabularFigures;

  /// Плитки категорий залиты цветом (а не прозрачной подложкой).
  final bool solidTiles;

  /// Палитра категорий, индекс в индекс с [CategoryVisuals.knownColors].
  final List<Color> categoryColors;

  static const List<FontFeature> _figures = <FontFeature>[
    FontFeature.tabularFigures(),
    FontFeature.liningFigures(),
  ];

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
    cardRadius: cardRadius,
    iconRadius: iconRadius,
    tileRadius: tileRadius,
    controlRadius: controlRadius,
    cardElevation: cardElevation,
    displayFontFamily: displayFontFamily,
    displayFontFallback: displayFontFallback,
    displayForHeadings: displayForHeadings,
    tabularFigures: tabularFigures,
    solidTiles: solidTiles,
    categoryColors: categoryColors,
  );

  /// Цвета и числа смешиваются; стиль, формы-круги и шрифты переключаются
  /// на середине перехода.
  @override
  SkinTokens lerp(covariant ThemeExtension<SkinTokens>? other, double t) {
    if (other is! SkinTokens) return this;
    final SkinTokens to = t < 0.5 ? this : other;
    Color c(Color a, Color b) => Color.lerp(a, b, t)!;
    double d(double a, double b) => lerpDouble(a, b, t)!;
    return SkinTokens(
      skin: to.skin,
      brightness: to.brightness,
      bg: c(bg, other.bg),
      surface: c(surface, other.surface),
      surface2: c(surface2, other.surface2),
      ink: c(ink, other.ink),
      muted: c(muted, other.muted),
      line: c(line, other.line),
      accent: c(accent, other.accent),
      onAccent: c(onAccent, other.onAccent),
      accentContainer: c(accentContainer, other.accentContainer),
      onAccentContainer: c(onAccentContainer, other.onAccentContainer),
      income: c(income, other.income),
      expense: c(expense, other.expense),
      error: c(error, other.error),
      onError: c(onError, other.onError),
      onCategory: c(onCategory, other.onCategory),
      shadow: c(shadow, other.shadow),
      cardRadius: d(cardRadius, other.cardRadius),
      iconRadius: to.iconRadius,
      tileRadius: to.tileRadius,
      controlRadius: d(controlRadius, other.controlRadius),
      cardElevation: d(cardElevation, other.cardElevation),
      displayFontFamily: to.displayFontFamily,
      displayFontFallback: to.displayFontFallback,
      displayForHeadings: to.displayForHeadings,
      tabularFigures: to.tabularFigures,
      solidTiles: to.solidTiles,
      categoryColors: <Color>[
        for (int i = 0; i < categoryColors.length; i++)
          c(categoryColors[i], other.categoryColors[i]),
      ],
    );
  }
}
