import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

import 'skin_tokens.dart';

/// Переход токенов [a] → [b] на доле [t]: цвета и числа смешиваются;
/// стиль, формы-круги, шрифты и флаги переключаются на середине.
SkinTokens lerpSkinTokens(SkinTokens a, SkinTokens b, double t) {
  final SkinTokens to = t < 0.5 ? a : b;
  Color c(Color x, Color y) => Color.lerp(x, y, t)!;
  double d(double x, double y) => lerpDouble(x, y, t)!;
  return SkinTokens(
    skin: to.skin,
    brightness: to.brightness,
    bg: c(a.bg, b.bg),
    surface: c(a.surface, b.surface),
    surface2: c(a.surface2, b.surface2),
    ink: c(a.ink, b.ink),
    muted: c(a.muted, b.muted),
    line: c(a.line, b.line),
    accent: c(a.accent, b.accent),
    onAccent: c(a.onAccent, b.onAccent),
    accentContainer: c(a.accentContainer, b.accentContainer),
    onAccentContainer: c(a.onAccentContainer, b.onAccentContainer),
    income: c(a.income, b.income),
    expense: c(a.expense, b.expense),
    error: c(a.error, b.error),
    onError: c(a.onError, b.onError),
    onCategory: c(a.onCategory, b.onCategory),
    shadow: c(a.shadow, b.shadow),
    ornament: c(a.ornament, b.ornament),
    cardRadius: d(a.cardRadius, b.cardRadius),
    iconRadius: to.iconRadius,
    tileRadius: to.tileRadius,
    controlRadius: d(a.controlRadius, b.controlRadius),
    cardElevation: d(a.cardElevation, b.cardElevation),
    displayFontFamily: to.displayFontFamily,
    displayFontFallback: to.displayFontFallback,
    displayForHeadings: to.displayForHeadings,
    textFontFamily: to.textFontFamily,
    tabularFigures: to.tabularFigures,
    solidTiles: to.solidTiles,
    pillControls: to.pillControls,
    categoryColors: <Color>[
      for (int i = 0; i < a.categoryColors.length; i++)
        c(a.categoryColors[i], b.categoryColors[i]),
    ],
  );
}
