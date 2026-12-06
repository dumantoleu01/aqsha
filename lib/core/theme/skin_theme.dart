import 'package:flutter/material.dart';

import 'skin_controls_theme.dart';
import 'skin_tokens.dart';
import 'skin_tokens_catalog.dart';

/// Тема нового стиля из его токенов: схема собирается из палитры макета
/// (не `fromSeed`), чтобы фон и поверхности были ровно как в макете.
ThemeData buildSkinTheme(SkinTokens t) {
  final ColorScheme scheme = _scheme(t);
  final ThemeData base = ThemeData(
    colorScheme: scheme,
    brightness: t.brightness,
    fontFamily: t.textFontFamily,
  );
  final TextTheme text = _textTheme(base.textTheme, t);
  // Кнопки, сегменты и чипы; у «Қара» — «таблетки».
  final OutlinedBorder control = t.pillControls
      ? const StadiumBorder()
      : RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(t.controlRadius),
        );
  return base.copyWith(
    scaffoldBackgroundColor: t.bg,
    textTheme: text,
    appBarTheme: AppBarTheme(
      backgroundColor: t.bg,
      foregroundColor: t.ink,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: text.titleLarge?.copyWith(
        fontWeight: FontWeight.w800,
        color: t.ink,
      ),
    ),
    cardTheme: CardThemeData(
      elevation: t.cardElevation,
      color: t.surface,
      shadowColor: t.shadow,
      surfaceTintColor: Colors.transparent,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(t.cardRadius),
      ),
      margin: const EdgeInsets.symmetric(vertical: 6),
    ),
    inputDecorationTheme: skinInputs(t),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: control,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: control,
        side: BorderSide(color: scheme.outline),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: t.accent,
      foregroundColor: t.onAccent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(t.controlRadius + 4),
      ),
    ),
    segmentedButtonTheme: skinSegments(t, control),
    navigationBarTheme: skinNavigation(t, text),
    chipTheme: ChipThemeData(
      backgroundColor: t.surface2,
      selectedColor: t.accentContainer,
      side: BorderSide(color: t.line),
      shape: control,
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: t.ink,
      unselectedLabelColor: t.muted,
      indicatorColor: t.accent,
      dividerColor: t.line,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: t.surface,
      modalBackgroundColor: t.surface,
      surfaceTintColor: Colors.transparent,
      dragHandleColor: t.line,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(t.cardRadius + 6),
        ),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: t.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(t.cardRadius + 6),
      ),
    ),
    datePickerTheme: DatePickerThemeData(
      backgroundColor: t.surface,
      surfaceTintColor: Colors.transparent,
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: t.accent,
      linearTrackColor: t.surface2,
    ),
    listTileTheme: ListTileThemeData(iconColor: t.muted),
    dividerTheme: DividerThemeData(color: t.line, space: 1),
    extensions: <ThemeExtension<dynamic>>[t],
  );
}

ColorScheme _scheme(SkinTokens t) {
  final bool dark = t.brightness == Brightness.dark;
  // Подложка цвета и текст на ней — как у акцента.
  Color soft(Color c) => softTint(c, t.surface, dark);
  Color deep(Color c) => deepTint(c, t.ink, dark);
  return ColorScheme(
    brightness: t.brightness,
    primary: t.accent,
    onPrimary: t.onAccent,
    primaryContainer: t.accentContainer,
    onPrimaryContainer: t.onAccentContainer,
    secondary: t.accent,
    onSecondary: t.onAccent,
    secondaryContainer: t.accentContainer,
    onSecondaryContainer: t.onAccentContainer,
    tertiary: t.income,
    onTertiary: t.onAccent,
    tertiaryContainer: soft(t.income),
    onTertiaryContainer: deep(t.income),
    error: t.error,
    onError: t.onError,
    errorContainer: soft(t.error),
    onErrorContainer: deep(t.error),
    surface: t.surface,
    onSurface: t.ink,
    onSurfaceVariant: t.muted,
    surfaceDim: t.bg,
    surfaceBright: t.surface,
    surfaceContainerLowest: t.surface,
    surfaceContainerLow: t.surface,
    surfaceContainer: t.surface,
    surfaceContainerHigh: t.surface2,
    surfaceContainerHighest: t.surface2,
    outline: Color.lerp(t.line, t.muted, 0.5),
    outlineVariant: t.line,
    inverseSurface: t.ink,
    onInverseSurface: t.bg,
    inversePrimary: t.accentContainer,
    surfaceTint: Colors.transparent,
  );
}

/// Заголовки — шрифтом стиля, если он ими пишет (у «Дала» — антиква).
TextTheme _textTheme(TextTheme base, SkinTokens t) {
  TextStyle? h(TextStyle? s) => s == null ? null : t.heading(s);
  return base.copyWith(
    displayLarge: h(base.displayLarge),
    displayMedium: h(base.displayMedium),
    displaySmall: h(base.displaySmall),
    headlineLarge: h(base.headlineLarge),
    headlineMedium: h(base.headlineMedium),
    headlineSmall: h(base.headlineSmall),
    titleLarge: h(base.titleLarge),
  );
}
