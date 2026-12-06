import 'package:flutter/material.dart';

import 'app_skin.dart';
import 'skin_theme.dart';
import 'skin_tokens.dart';
import 'skin_tokens_catalog.dart';

/// Темы приложения (Material 3): стиль ([AppSkin]) × яркость. Токены стиля —
/// в расширении [SkinTokens] (есть в каждой теме).
///
/// Темы кэшируются: та же пара — тот же объект, поэтому `AnimatedTheme` в
/// `MaterialApp` запускает переход только при настоящей смене темы.
abstract final class AppTheme {
  static final Map<(AppSkin, Brightness), ThemeData> _cache =
      <(AppSkin, Brightness), ThemeData>{};

  /// Светлая «Классика».
  static ThemeData get light => of(AppSkin.classic, Brightness.light);

  /// Тёмная «Классика».
  static ThemeData get dark => of(AppSkin.classic, Brightness.dark);

  /// Тема стиля [skin] для яркости [brightness]. У всегда тёмных стилей —
  /// одна и та же тёмная тема при любой [brightness].
  static ThemeData of(AppSkin skin, Brightness brightness) {
    final Brightness actual = skin.brightnessFor(brightness);
    return _cache.putIfAbsent(
      (skin, actual),
      () => skin == AppSkin.classic
          ? _buildClassic(actual)
          : buildSkinTheme(SkinTokens.of(skin, actual)),
    );
  }

  /// «Классика» — вид до стилей, без изменений: светлая и тёмная с единым
  /// зелёным акцентом.
  static ThemeData _buildClassic(Brightness brightness) {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: classicSeedColor,
      brightness: brightness,
    );
    final ThemeData base = ThemeData(
      colorScheme: scheme,
      brightness: brightness,
    );

    return base.copyWith(
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 2,
        centerTitle: false,
        titleTextStyle: base.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          color: scheme.onSurface,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.45),
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        margin: const EdgeInsets.symmetric(vertical: 6),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerHighest.withValues(alpha: 0.35),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.primary, width: 1.6),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        elevation: 2,
        backgroundColor: scheme.surface,
        indicatorColor: scheme.primaryContainer,
        labelTextStyle: WidgetStateProperty.all(base.textTheme.labelMedium),
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant.withValues(alpha: 0.5),
        space: 1,
      ),
      extensions: <ThemeExtension<dynamic>>[classicSkinTokens(scheme)],
    );
  }
}
