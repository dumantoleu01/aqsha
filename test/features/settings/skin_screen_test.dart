import 'package:aqsha/core/scene/live_effects_cubit.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/core/theme/skin_cubit.dart';
import 'package:aqsha/core/theme/skin_tokens.dart';
import 'package:aqsha/core/theme/theme_cubit.dart';
import 'package:aqsha/features/settings/presentation/skin_screen.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SkinCubit skins;
  late ThemeCubit themes;
  late LiveEffectsCubit effects;

  Future<void> init({String? themeMode}) async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'theme_mode': ?themeMode,
    });
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    skins = SkinCubit(prefs);
    themes = ThemeCubit(prefs);
    effects = LiveEffectsCubit(prefs);
  }

  tearDown(() async {
    await skins.close();
    await themes.close();
    await effects.close();
  });

  /// Экран «Стиль» в приложении: тема — от стиля и от режима темы,
  /// как в настоящем `AqshaApp`.
  Widget app() => MultiBlocProvider(
    providers: <BlocProvider<dynamic>>[
      BlocProvider<SkinCubit>.value(value: skins),
      BlocProvider<ThemeCubit>.value(value: themes),
      BlocProvider<LiveEffectsCubit>.value(value: effects),
    ],
    child: Builder(
      builder: (BuildContext context) {
        final AppSkin skin = context.watch<SkinCubit>().state;
        final ThemeMode mode = context.watch<ThemeCubit>().state;
        return MaterialApp(
          theme: AppTheme.of(skin, Brightness.light),
          darkTheme: AppTheme.of(skin, Brightness.dark),
          themeMode: mode,
          locale: const Locale('ru'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: const SkinScreen(),
        );
      },
    ),
  );

  /// Высокий экран: все карточки стилей видны без прокрутки.
  Future<void> pumpScreen(WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(420, 2200));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
  }

  SkinTokens appTokens(WidgetTester tester) => Theme.of(
    tester.element(find.byType(SkinScreen)),
  ).extension<SkinTokens>()!;

  Finder variant(AppSkin skin, Brightness b) =>
      find.byKey(ValueKey<String>('skin-variant-${skin.name}-${b.name}'));

  testWidgets('семь стилей: у пяти — светлый и тёмный, у двух — один', (
    WidgetTester tester,
  ) async {
    await init(themeMode: 'dark');
    await pumpScreen(tester);

    for (final String name in <String>[
      'Түн',
      'Дала',
      'Pop',
      'Қара',
      'Классика',
      'Жаңа жыл',
      'Тәуелсіздік',
    ]) {
      expect(find.text(name), findsOneWidget);
    }
    // Money.format ставит неразрывные пробелы.
    expect(find.textContaining(RegExp(r'^186\s400\s₸$')), findsNWidgets(12));
    expect(find.byKey(const ValueKey<String>('skin-dot')), findsNWidgets(48));
    expect(find.text('Только тёмная'), findsNWidgets(2));

    final Set<String> previews = tester
        .widgetList<Theme>(
          find.descendant(
            of: find.byType(SkinScreen),
            matching: find.byType(Theme),
          ),
        )
        .map((Theme t) => t.data.extension<SkinTokens>()!)
        .map((SkinTokens t) => '${t.skin.name}-${t.brightness.name}')
        .toSet();
    expect(previews, <String>{
      for (final AppSkin s in AppSkin.values)
        for (final Brightness b in Brightness.values)
          '${s.name}-${s.brightnessFor(b).name}',
    });
  });

  testWidgets('праздничные стили — отдельным разделом в конце', (
    WidgetTester tester,
  ) async {
    await init();
    await pumpScreen(tester);

    final double festive = tester.getTopLeft(find.text('Праздничные')).dy;
    expect(tester.getTopLeft(find.text('Классика')).dy, lessThan(festive));
    expect(tester.getTopLeft(find.text('Жаңа жыл')).dy, greaterThan(festive));
    expect(
      tester.getTopLeft(find.text('Тәуелсіздік')).dy,
      greaterThan(festive),
    );
  });

  testWidgets('единственный вариант «Қара» выбирает стиль, тему не трогает', (
    WidgetTester tester,
  ) async {
    await init(themeMode: 'light');
    await pumpScreen(tester);

    await tester.tap(variant(AppSkin.qara, Brightness.dark));
    await tester.pumpAndSettle();

    expect(skins.state, AppSkin.qara);
    expect(themes.state, ThemeMode.light);
    // Тема светлая, а «Қара» всё равно тёмный.
    expect(appTokens(tester).brightness, Brightness.dark);
    expect(
      tester.getSemantics(variant(AppSkin.qara, Brightness.dark)),
      containsSemantics(isSelected: true),
    );
  });

  testWidgets('«Живые эффекты» выключаются на экране стиля', (
    WidgetTester tester,
  ) async {
    await init();
    await pumpScreen(tester);
    expect(effects.state, isTrue);

    await tester.tap(find.text('Живые эффекты'));
    await tester.pumpAndSettle();

    expect(effects.state, isFalse);
  });

  testWidgets('отмечены выбранный стиль и действующий вариант темы', (
    WidgetTester tester,
  ) async {
    await init(themeMode: 'light');
    await pumpScreen(tester);

    expect(
      tester.getSemantics(variant(AppSkin.tun, Brightness.light)),
      containsSemantics(isSelected: true, isButton: true),
    );
    expect(
      tester.getSemantics(variant(AppSkin.tun, Brightness.dark)),
      containsSemantics(isSelected: false),
    );
    expect(
      tester.getSemantics(variant(AppSkin.dala, Brightness.light)),
      containsSemantics(isSelected: false),
    );
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
  });

  testWidgets('нажатие на светлый вариант: стиль и светлая тема сразу', (
    WidgetTester tester,
  ) async {
    await init(themeMode: 'dark');
    await pumpScreen(tester);
    expect(appTokens(tester).brightness, Brightness.dark);

    await tester.tap(variant(AppSkin.dala, Brightness.light));
    await tester.pumpAndSettle();

    expect(skins.state, AppSkin.dala);
    expect(themes.state, ThemeMode.light);
    expect(appTokens(tester).skin, AppSkin.dala);
    expect(appTokens(tester).brightness, Brightness.light);
  });

  testWidgets('нажатие на название меняет только стиль, тему не трогает', (
    WidgetTester tester,
  ) async {
    await init();
    await pumpScreen(tester);

    await tester.tap(find.text('Pop'));
    await tester.pumpAndSettle();

    expect(skins.state, AppSkin.pop);
    expect(themes.state, ThemeMode.system);
  });

  testWidgets('переключатель темы на экране стиля', (
    WidgetTester tester,
  ) async {
    await init();
    await pumpScreen(tester);

    await tester.tap(find.byKey(const ValueKey<String>('theme-mode-dark')));
    await tester.pumpAndSettle();
    expect(themes.state, ThemeMode.dark);
    expect(appTokens(tester).brightness, Brightness.dark);

    await tester.tap(find.byKey(const ValueKey<String>('theme-mode-system')));
    await tester.pumpAndSettle();
    expect(themes.state, ThemeMode.system);
  });

  testWidgets('узкий экран (320 pt): два превью и переключатель помещаются', (
    WidgetTester tester,
  ) async {
    await init();
    await tester.binding.setSurfaceSize(const Size(320, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(variant(AppSkin.classic, Brightness.dark), findsOneWidget);
  });
}
