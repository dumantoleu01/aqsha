import 'dart:math';

import 'package:aqsha/core/scene/live_effects_cubit.dart';
import 'package:aqsha/core/scene/scene_kind.dart';
import 'package:aqsha/core/scene/scene_layer.dart';
import 'package:aqsha/core/scene/scene_painter.dart';
import 'package:aqsha/core/scene/snow_caps.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/core/ui/live_amount.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  const TextStyle style = TextStyle(fontSize: 40, height: 1.15);

  Widget app(Widget child, {bool reduceMotion = false}) => MaterialApp(
    theme: AppTheme.of(AppSkin.janaJyl, Brightness.dark),
    locale: const Locale('ru'),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    builder: (BuildContext context, Widget? a) => MediaQuery(
      data: MediaQuery.of(context).copyWith(disableAnimations: reduceMotion),
      child: a!,
    ),
    home: Scaffold(body: Center(child: child)),
  );

  testWidgets('сумма читается одной строкой', (WidgetTester tester) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await tester.pumpWidget(app(const LiveAmount('1 500 ₸', style: style)));

    expect(find.bySemanticsLabel('1 500 ₸'), findsOneWidget);
    expect(find.text('5'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('новая сумма: прокручиваются только изменившиеся цифры', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(app(const LiveAmount('1 500 ₸', style: style)));
    await tester.pumpWidget(app(const LiveAmount('1 700 ₸', style: style)));
    await tester.pump(const Duration(milliseconds: 150));

    // Посреди прокрутки видны и старая, и новая цифра; «1» не трогали.
    expect(find.text('5'), findsOneWidget);
    expect(find.text('7'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);

    await tester.pumpAndSettle();
    expect(find.text('5'), findsNothing);
    expect(find.text('7'), findsOneWidget);
  });

  testWidgets('«Уменьшить движение» — новая сумма сразу', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      app(const LiveAmount('1 500 ₸', style: style), reduceMotion: true),
    );
    await tester.pumpWidget(
      app(const LiveAmount('1 700 ₸', style: style), reduceMotion: true),
    );
    await tester.pump();

    expect(find.text('5'), findsNothing);
    expect(find.text('7'), findsOneWidget);
  });

  group('снег на цифрах', () {
    late LiveEffectsCubit effects;

    setUp(() async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      effects = LiveEffectsCubit(await SharedPreferences.getInstance());
    });

    tearDown(() => effects.close());

    Widget snowy({bool snow = true}) => BlocProvider<LiveEffectsCubit>.value(
      value: effects,
      child: SceneLayer(
        kind: SceneKind.snow,
        random: Random(2),
        child: Center(
          child: LiveAmount('184 250 ₸', style: style, snow: snow),
        ),
      ),
    );

    final Finder caps = find.byWidgetPredicate(
      (Widget w) => w is CustomPaint && w.foregroundPainter is SnowCapsPainter,
    );

    ScenePainter scene(WidgetTester tester) =>
        tester
                .widget<CustomPaint>(
                  find.byWidgetPredicate(
                    (Widget w) =>
                        w is CustomPaint && w.foregroundPainter is ScenePainter,
                  ),
                )
                .foregroundPainter!
            as ScenePainter;

    testWidgets('в снежной сцене на цифрах лежат шапки', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(app(snowy(), reduceMotion: true));
      await tester.pump();
      expect(caps, findsOneWidget);
    });

    testWidgets('без снега или без сцены — шапок нет', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(app(snowy(snow: false), reduceMotion: true));
      expect(caps, findsNothing);

      await tester.pumpWidget(
        app(const LiveAmount('184 250 ₸', style: style, snow: true)),
      );
      expect(caps, findsNothing);
    });

    testWidgets('тап стряхивает снег крошками', (WidgetTester tester) async {
      await tester.pumpWidget(app(snowy()));
      // 3 секунды сцены: снег успел лечь.
      for (int i = 0; i < 60; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(scene(tester).field.bursts, isEmpty);

      await tester.tap(find.byType(LiveAmount));
      await tester.pump();

      expect(scene(tester).field.bursts, isNotEmpty);
      await tester.pumpWidget(const SizedBox());
    });
  });
}
