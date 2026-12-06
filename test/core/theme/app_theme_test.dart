import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/core/theme/skin_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Фон экрана, поверхность карточки и акцент из макета
/// (`redesign-directions.html`, поле `pal`), радиус карточки — поле `r`.
const Map<(AppSkin, Brightness), (int, int, int, double)> _mockup =
    <(AppSkin, Brightness), (int, int, int, double)>{
      (AppSkin.tun, Brightness.light): (0xFFF4F7FC, 0xFFFFFFFF, 0xFF0A84D6, 18),
      (AppSkin.tun, Brightness.dark): (0xFF0A0F1A, 0xFF121A2A, 0xFF4CC3FF, 18),
      (AppSkin.dala, Brightness.light): (
        0xFFF6F0E6,
        0xFFFFFBF4,
        0xFFC8553D,
        16,
      ),
      (AppSkin.dala, Brightness.dark): (0xFF1A1612, 0xFF241F19, 0xFFE07A5F, 16),
      (AppSkin.pop, Brightness.light): (0xFFF2FBF5, 0xFFFFFFFF, 0xFF12A65E, 24),
      (AppSkin.pop, Brightness.dark): (0xFF0D1512, 0xFF17221C, 0xFF3DDC84, 24),
      // Этап 9: themes-mockups.html.
      (AppSkin.qara, Brightness.dark): (0xFF000000, 0xFF141414, 0xFFC6F24E, 20),
      (AppSkin.janaJyl, Brightness.dark): (
        0xFF0A1424,
        0xFF12213A,
        0xFFFFC857,
        20,
      ),
      (AppSkin.tauelsizdik, Brightness.light): (
        0xFFEFF9FC,
        0xFFFFFFFF,
        0xFF00758B,
        18,
      ),
      (AppSkin.tauelsizdik, Brightness.dark): (
        0xFF04212A,
        0xFF0A2F3A,
        0xFF35C9E3,
        18,
      ),
    };

void main() {
  test('тема строится для всех стилей и яркостей, токены — в теме', () {
    for (final AppSkin skin in AppSkin.values) {
      for (final Brightness b in Brightness.values) {
        final ThemeData theme = AppTheme.of(skin, b);
        final SkinTokens? tokens = theme.extension<SkinTokens>();
        // «Қара» и «Жаңа жыл» — всегда тёмные.
        final Brightness actual = skin.brightnessFor(b);
        expect(theme.brightness, actual, reason: '${skin.name}/${b.name}');
        expect(theme.colorScheme.brightness, actual);
        expect(tokens, isNotNull);
        expect(tokens!.skin, skin);
        expect(tokens.brightness, actual);
      }
    }
  });

  test('новые стили: фон, карточка, акцент и радиус — как в макете', () {
    for (final MapEntry<(AppSkin, Brightness), (int, int, int, double)> e
        in _mockup.entries) {
      final (AppSkin skin, Brightness b) = e.key;
      final (int bg, int surface, int accent, double radius) = e.value;
      final ThemeData theme = AppTheme.of(skin, b);
      final String why = '${skin.name}/${b.name}';
      expect(theme.scaffoldBackgroundColor, Color(bg), reason: why);
      expect(theme.appBarTheme.backgroundColor, Color(bg), reason: why);
      expect(theme.cardTheme.color, Color(surface), reason: why);
      expect(theme.colorScheme.primary, Color(accent), reason: why);
      expect(
        theme.cardTheme.shape,
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius)),
        reason: why,
      );
    }
  });

  test('«Классика» — прежняя тема: зелёный seed, карточки и поля', () {
    for (final Brightness b in Brightness.values) {
      final ThemeData theme = AppTheme.of(AppSkin.classic, b);
      final ColorScheme expected = ColorScheme.fromSeed(
        seedColor: const Color(0xFF1B8E5A),
        brightness: b,
      );
      expect(theme.colorScheme, expected);
      expect(theme.scaffoldBackgroundColor, expected.surface);
      expect(
        theme.cardTheme.color,
        expected.surfaceContainerHighest.withValues(alpha: 0.45),
      );
      expect(
        theme.cardTheme.shape,
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      );
      expect(
        theme.inputDecorationTheme.fillColor,
        expected.surfaceContainerHighest.withValues(alpha: 0.35),
      );
      expect(
        theme.navigationBarTheme.indicatorColor,
        expected.primaryContainer,
      );
    }
    expect(
      AppTheme.light,
      same(AppTheme.of(AppSkin.classic, Brightness.light)),
    );
    expect(AppTheme.dark, same(AppTheme.of(AppSkin.classic, Brightness.dark)));
  });

  test(
    'тема кэшируется: та же пара — тот же объект (без лишних переходов)',
    () {
      expect(
        AppTheme.of(AppSkin.dala, Brightness.dark),
        same(AppTheme.of(AppSkin.dala, Brightness.dark)),
      );
      expect(
        AppTheme.of(AppSkin.dala, Brightness.dark),
        isNot(same(AppTheme.of(AppSkin.dala, Brightness.light))),
      );
    },
  );

  test('заголовок экрана у «Дала» — антиква, у остальных — системный', () {
    expect(
      AppTheme.of(
        AppSkin.dala,
        Brightness.light,
      ).appBarTheme.titleTextStyle?.fontFamily,
      'Georgia',
    );
    for (final AppSkin skin in <AppSkin>[AppSkin.tun, AppSkin.pop]) {
      expect(
        AppTheme.of(
          skin,
          Brightness.light,
        ).appBarTheme.titleTextStyle?.fontFamily,
        isNot('Georgia'),
      );
    }
  });

  test('«Қара»: весь текст — Inter, кнопки и сегменты — «таблетки»', () {
    final ThemeData qara = AppTheme.of(AppSkin.qara, Brightness.dark);
    expect(qara.textTheme.bodyMedium?.fontFamily, 'Inter');
    expect(qara.textTheme.labelLarge?.fontFamily, 'Inter');
    expect(qara.appBarTheme.titleTextStyle?.fontFamily, 'Inter');
    expect(
      qara.filledButtonTheme.style?.shape?.resolve(<WidgetState>{}),
      isA<StadiumBorder>(),
    );
    expect(
      qara.segmentedButtonTheme.style?.shape?.resolve(<WidgetState>{}),
      isA<StadiumBorder>(),
    );
    // Поля ввода остаются со скруглёнными углами.
    expect(qara.inputDecorationTheme.border, isA<OutlineInputBorder>());
  });

  test('у остальных стилей текст системный, кнопки — с радиусом стиля', () {
    for (final AppSkin skin in <AppSkin>[
      AppSkin.tun,
      AppSkin.janaJyl,
      AppSkin.tauelsizdik,
    ]) {
      final ThemeData theme = AppTheme.of(skin, Brightness.light);
      expect(theme.textTheme.bodyMedium?.fontFamily, isNot('Inter'));
      expect(
        theme.filledButtonTheme.style?.shape?.resolve(<WidgetState>{}),
        isA<RoundedRectangleBorder>(),
        reason: skin.name,
      );
    }
  });
}
