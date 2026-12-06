import 'package:flutter/material.dart';

import 'app_skin.dart';

/// Базовые цвета стиля: из макета `redesign-directions.html` (поле `pal`)
/// плюс цвет ошибки. Производные цвета (контейнер акцента, текст на нём) —
/// в `SkinTokens.of`. У «Классики» палитры нет: её цвета — из
/// `ColorScheme.fromSeed`.
@immutable
class SkinPalette {
  const SkinPalette({
    required this.bg,
    required this.surface,
    required this.surface2,
    required this.ink,
    required this.muted,
    required this.line,
    required this.accent,
    required this.income,
    required this.error,
    required this.shadow,
    this.ornament,
  });

  final Color bg;
  final Color surface;
  final Color surface2;
  final Color ink;
  final Color muted;
  final Color line;
  final Color accent;
  final Color income;
  final Color error;

  /// Тень карточки (в тёмной теме — прозрачная).
  final Color shadow;

  /// Цвет украшений (орнамент, гирлянда, искры, лучи); `null` — акцент.
  /// Только для украшений: на белом золото «Тәуелсіздік» даёт 2,3 : 1.
  final Color? ornament;

  /// Палитра стиля [skin] для яркости [brightness]; у «Классики» — `null`.
  /// У всегда тёмных стилей яркость не важна.
  static SkinPalette? of(AppSkin skin, Brightness brightness) {
    final bool dark = skin.brightnessFor(brightness) == Brightness.dark;
    return switch (skin) {
      AppSkin.tun => dark ? _tunDark : _tunLight,
      AppSkin.dala => dark ? _dalaDark : _dalaLight,
      AppSkin.pop => dark ? _popDark : _popLight,
      AppSkin.qara => _qara,
      AppSkin.janaJyl => _janaJyl,
      AppSkin.tauelsizdik => dark ? _tauDark : _tauLight,
      AppSkin.classic => null,
    };
  }

  // Этап 9: themes-mockups.html. Контраст по WCAG — в плане этапа.

  static const SkinPalette _qara = SkinPalette(
    bg: Color(0xFF000000),
    surface: Color(0xFF141414),
    surface2: Color(0xFF1F1F1F),
    ink: Color(0xFFFFFFFF),
    muted: Color(0xFF9A9A9A),
    line: Color(0xFF262626),
    accent: Color(0xFFC6F24E),
    income: Color(0xFF3DDC84),
    error: Color(0xFFFF6B7A),
    shadow: Color(0x00000000),
  );

  static const SkinPalette _janaJyl = SkinPalette(
    bg: Color(0xFF0A1424),
    surface: Color(0xFF12213A),
    surface2: Color(0xFF1A2E4E),
    ink: Color(0xFFF3F7FF),
    muted: Color(0xFF8FA2C0),
    line: Color(0xFF1E3252),
    accent: Color(0xFFFFC857),
    income: Color(0xFF4ADE80),
    error: Color(0xFFFF6B6B),
    shadow: Color(0x00000000),
    ornament: Color(0xFFFF5A5F),
  );

  static const SkinPalette _tauLight = SkinPalette(
    bg: Color(0xFFEFF9FC),
    surface: Color(0xFFFFFFFF),
    surface2: Color(0xFFDDF1F6),
    ink: Color(0xFF062A33),
    muted: Color(0xFF4F6F78),
    line: Color(0xFFD3E9EF),
    accent: Color(0xFF00758B),
    income: Color(0xFF147A4A),
    error: Color(0xFFC8323F),
    shadow: Color(0x1400465A),
    ornament: Color(0xFFD9A300),
  );

  static const SkinPalette _tauDark = SkinPalette(
    bg: Color(0xFF04212A),
    surface: Color(0xFF0A2F3A),
    surface2: Color(0xFF11404E),
    ink: Color(0xFFEAF8FB),
    muted: Color(0xFF8DB3BD),
    line: Color(0xFF124652),
    accent: Color(0xFF35C9E3),
    income: Color(0xFF3DDC84),
    error: Color(0xFFFF7A85),
    shadow: Color(0x00000000),
    ornament: Color(0xFFFFCB3D),
  );

  static const SkinPalette _tunLight = SkinPalette(
    bg: Color(0xFFF4F7FC),
    surface: Color(0xFFFFFFFF),
    surface2: Color(0xFFEAF0F8),
    ink: Color(0xFF0B1324),
    muted: Color(0xFF5B6880),
    line: Color(0xFFE3E9F2),
    accent: Color(0xFF0A84D6),
    income: Color(0xFF12A35A),
    error: Color(0xFFD93A4A),
    shadow: Color(0x0F0A1428),
  );

  static const SkinPalette _tunDark = SkinPalette(
    bg: Color(0xFF0A0F1A),
    surface: Color(0xFF121A2A),
    surface2: Color(0xFF1A2438),
    ink: Color(0xFFEEF3FF),
    muted: Color(0xFF8A97B3),
    line: Color(0xFF1E2940),
    accent: Color(0xFF4CC3FF),
    income: Color(0xFF2FD47A),
    error: Color(0xFFFF6B7A),
    shadow: Color(0x00000000),
  );

  static const SkinPalette _dalaLight = SkinPalette(
    bg: Color(0xFFF6F0E6),
    surface: Color(0xFFFFFBF4),
    surface2: Color(0xFFEFE6D7),
    ink: Color(0xFF2A2118),
    muted: Color(0xFF8A7C6A),
    line: Color(0xFFE9DFCF),
    accent: Color(0xFFC8553D),
    income: Color(0xFF4F7A43),
    error: Color(0xFFA8322D),
    shadow: Color(0x14503C1E),
  );

  static const SkinPalette _dalaDark = SkinPalette(
    bg: Color(0xFF1A1612),
    surface: Color(0xFF241F19),
    surface2: Color(0xFF2F2820),
    ink: Color(0xFFF3EADC),
    muted: Color(0xFFA8998A),
    line: Color(0xFF342C23),
    accent: Color(0xFFE07A5F),
    income: Color(0xFF8DB580),
    error: Color(0xFFF08A7E),
    shadow: Color(0x00000000),
  );

  static const SkinPalette _popLight = SkinPalette(
    bg: Color(0xFFF2FBF5),
    surface: Color(0xFFFFFFFF),
    surface2: Color(0xFFE4F5EA),
    ink: Color(0xFF0E1A14),
    muted: Color(0xFF5F7268),
    line: Color(0xFFE3EFE7),
    accent: Color(0xFF12A65E),
    income: Color(0xFF12A65E),
    error: Color(0xFFDC2F45),
    shadow: Color(0x40145032),
  );

  static const SkinPalette _popDark = SkinPalette(
    bg: Color(0xFF0D1512),
    surface: Color(0xFF17221C),
    surface2: Color(0xFF213029),
    ink: Color(0xFFEAF6EF),
    muted: Color(0xFF8FA79A),
    line: Color(0xFF23332B),
    accent: Color(0xFF3DDC84),
    income: Color(0xFF3DDC84),
    error: Color(0xFFFF6B78),
    shadow: Color(0x00000000),
  );
}
