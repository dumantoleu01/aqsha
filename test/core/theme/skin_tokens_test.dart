import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/core/theme/skin_context.dart';
import 'package:aqsha/core/theme/skin_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const TextStyle base = TextStyle(fontSize: 40, fontWeight: FontWeight.w400);

  group('цвет категории', () {
    final SkinTokens tun = SkinTokens.of(AppSkin.tun, Brightness.light);
    final SkinTokens classic = SkinTokens.of(AppSkin.classic, Brightness.light);

    test('цвет из палитры — в оттенке стиля', () {
      expect(
        tun.categoryColor(0xFF4CAF50, fallback: Colors.black),
        const Color(0xFF17A864),
      );
    });

    test('без цвета — запасной цвет места вызова', () {
      expect(tun.categoryColor(null, fallback: Colors.black), Colors.black);
    });

    test('свой цвет вне палитры — как есть', () {
      expect(
        tun.categoryColor(0xFF123456, fallback: Colors.black),
        const Color(0xFF123456),
      );
    });

    test('«Классика» — цвет из БД без изменений', () {
      expect(
        classic.categoryColor(0xFF4CAF50, fallback: Colors.black),
        const Color(0xFF4CAF50),
      );
    });
  });

  group('доход и расход', () {
    test('«Классика»: доход — прежний зелёный, расход — error схемы', () {
      for (final Brightness b in Brightness.values) {
        final ThemeData theme = AppTheme.of(AppSkin.classic, b);
        final SkinTokens t = theme.extension<SkinTokens>()!;
        expect(t.income, const Color(0xFF2E7D32));
        expect(t.expense, theme.colorScheme.error);
      }
    });

    test('«Түн»: доход из макета, расход — цвет текста', () {
      final SkinTokens light = SkinTokens.of(AppSkin.tun, Brightness.light);
      final SkinTokens dark = SkinTokens.of(AppSkin.tun, Brightness.dark);
      expect(light.income, const Color(0xFF12A35A));
      expect(dark.income, const Color(0xFF2FD47A));
      expect(light.expense, const Color(0xFF0B1324));
      expect(dark.expense, const Color(0xFFEEF3FF));
    });
  });

  group('шрифт сумм', () {
    test('«Түн»: суммы — системный шрифт, цифры одинаковой ширины', () {
      final SkinTokens t = SkinTokens.of(AppSkin.tun, Brightness.light);
      for (final TextStyle s in <TextStyle>[t.amount(base), t.display(base)]) {
        expect(s.fontFamily, isNull);
        expect(s.fontFeatures, contains(const FontFeature.tabularFigures()));
      }
    });

    test('«Дала»: крупные цифры — Georgia с запасным serif', () {
      final TextStyle s = SkinTokens.of(
        AppSkin.dala,
        Brightness.dark,
      ).display(base);
      expect(s.fontFamily, 'Georgia');
      expect(s.fontFamilyFallback, contains('serif'));
      expect(s.fontFeatures, contains(const FontFeature.tabularFigures()));
    });

    test('«Дала»: суммы в списках — системный шрифт', () {
      final TextStyle s = SkinTokens.of(
        AppSkin.dala,
        Brightness.light,
      ).amount(base);
      expect(s.fontFamily, isNull);
      expect(s.fontFeatures, contains(const FontFeature.tabularFigures()));
    });

    test('«Pop»: крупные цифры — округлый Arial Rounded MT Bold', () {
      final TextStyle s = SkinTokens.of(
        AppSkin.pop,
        Brightness.light,
      ).display(base);
      expect(s.fontFamily, 'Arial Rounded MT Bold');
      expect(s.fontFamilyFallback, isNotEmpty);
    });

    test('«Классика» — стиль текста не меняется', () {
      final SkinTokens t = SkinTokens.of(AppSkin.classic, Brightness.light);
      expect(t.amount(base), same(base));
      expect(t.display(base), same(base));
      expect(t.heading(base), same(base));
    });

    test('заголовки антиквой — только у «Дала»', () {
      expect(
        SkinTokens.of(AppSkin.dala, Brightness.light).heading(base).fontFamily,
        'Georgia',
      );
      expect(
        SkinTokens.of(AppSkin.pop, Brightness.light).heading(base),
        same(base),
      );
    });
  });

  group('украшение и новые стили', () {
    test('у прежних стилей украшение — цвет акцента', () {
      for (final AppSkin skin in <AppSkin>[
        AppSkin.tun,
        AppSkin.dala,
        AppSkin.pop,
        AppSkin.classic,
      ]) {
        for (final Brightness b in Brightness.values) {
          final SkinTokens t = SkinTokens.of(skin, b);
          expect(t.ornament, t.accent, reason: '${skin.name}/${b.name}');
        }
      }
    });

    test('украшения: золото «Тәуелсіздік», красный шар «Жаңа жыл»', () {
      expect(
        SkinTokens.of(AppSkin.tauelsizdik, Brightness.light).ornament,
        const Color(0xFFD9A300),
      );
      expect(
        SkinTokens.of(AppSkin.tauelsizdik, Brightness.dark).ornament,
        const Color(0xFFFFCB3D),
      );
      expect(
        SkinTokens.of(AppSkin.janaJyl, Brightness.dark).ornament,
        const Color(0xFFFF5A5F),
      );
    });

    test('«Қара»: цифры Inter одинаковой ширины, чёрный текст на лайме', () {
      final SkinTokens t = SkinTokens.of(AppSkin.qara, Brightness.light);
      expect(t.brightness, Brightness.dark);
      expect(t.onAccent, const Color(0xFF000000));
      final TextStyle s = t.display(base);
      expect(s.fontFamily, 'Inter');
      expect(s.fontFeatures, contains(const FontFeature.tabularFigures()));
      expect(t.textFontFamily, 'Inter');
      expect(t.pillControls, isTrue);
    });

    test('«Жаңа жыл»: категории — круглые залитые «шары»', () {
      final SkinTokens t = SkinTokens.of(AppSkin.janaJyl, Brightness.dark);
      expect(t.iconRadius, isNull);
      expect(t.tileRadius, isNull);
      expect(t.solidTiles, isTrue);
    });

    test('lerp смешивает украшение', () {
      final SkinTokens a = SkinTokens.of(AppSkin.tun, Brightness.dark);
      final SkinTokens b = SkinTokens.of(AppSkin.janaJyl, Brightness.dark);
      expect(a.lerp(b, 0.5).ornament, Color.lerp(a.ornament, b.ornament, 0.5));
      expect(a.lerp(b, 0.75).pillControls, b.pillControls);
    });
  });

  test('lerp: цвета смешиваются, стиль переключается на середине', () {
    final SkinTokens a = SkinTokens.of(AppSkin.tun, Brightness.light);
    final SkinTokens b = SkinTokens.of(AppSkin.dala, Brightness.light);
    final SkinTokens mid = a.lerp(b, 0.25);
    expect(mid.skin, AppSkin.tun);
    expect(mid.bg, Color.lerp(a.bg, b.bg, 0.25));
    expect(a.lerp(b, 0.75).skin, AppSkin.dala);
    expect(
      mid.categoryColor(0xFF4CAF50, fallback: Colors.black),
      Color.lerp(const Color(0xFF17A864), const Color(0xFF5A7D4F), 0.25),
    );
  });

  testWidgets('context.skin — токены текущей темы; без них — «Классика»', (
    WidgetTester tester,
  ) async {
    late SkinTokens fromTheme;
    late SkinTokens bare;
    await tester.pumpWidget(
      Column(
        children: <Widget>[
          Theme(
            data: AppTheme.of(AppSkin.pop, Brightness.dark),
            child: Builder(
              builder: (BuildContext context) {
                fromTheme = context.skin;
                return const SizedBox();
              },
            ),
          ),
          Theme(
            data: ThemeData(),
            child: Builder(
              builder: (BuildContext context) {
                bare = context.skin;
                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
    expect(fromTheme.skin, AppSkin.pop);
    expect(fromTheme.brightness, Brightness.dark);
    expect(bare.skin, AppSkin.classic);
  });
}
