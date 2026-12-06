import 'dart:math';

import 'package:aqsha/core/scene/live_effects_cubit.dart';
import 'package:aqsha/core/scene/scene_kind.dart';
import 'package:aqsha/core/scene/scene_layer.dart';
import 'package:aqsha/core/scene/scene_painter.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late LiveEffectsCubit effects;

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    effects = LiveEffectsCubit(await SharedPreferences.getInstance());
  });

  tearDown(() => effects.close());

  final Finder painter = find.byWidgetPredicate(
    (Widget w) => w is CustomPaint && w.foregroundPainter is ScenePainter,
  );

  Future<void> pumpLayer(
    WidgetTester tester, {
    SceneKind kind = SceneKind.snow,
    bool withCubit = true,
    bool reduceMotion = false,
    SceneController? controller,
  }) async {
    final Widget layer = SceneLayer(
      kind: kind,
      controller: controller,
      confettiColors: const <Color>[Colors.red, Colors.amber],
      random: Random(1),
      child: const SizedBox.expand(child: Text('главная')),
    );
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.of(AppSkin.janaJyl, Brightness.dark),
        builder: (BuildContext context, Widget? app) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: reduceMotion),
          child: app!,
        ),
        home: Scaffold(
          body: withCubit
              ? BlocProvider<LiveEffectsCubit>.value(
                  value: effects,
                  child: layer,
                )
              : layer,
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('снег идёт: сцена рисуется и тикер просит кадры', (
    WidgetTester tester,
  ) async {
    await pumpLayer(tester);

    expect(painter, findsOneWidget);
    expect(find.text('главная'), findsOneWidget);
    expect(tester.binding.hasScheduledFrame, isTrue);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('«Уменьшить движение» — неподвижный снег без тикера', (
    WidgetTester tester,
  ) async {
    await pumpLayer(tester, reduceMotion: true);

    final CustomPaint paint = tester.widget<CustomPaint>(painter);
    expect((paint.foregroundPainter! as ScenePainter).field.ambient, hasLength(60));
    expect(tester.binding.hasScheduledFrame, isFalse);
  });

  testWidgets('эффекты выключены или их настройки нет — только содержимое', (
    WidgetTester tester,
  ) async {
    await effects.setEnabled(false);
    await pumpLayer(tester);
    expect(painter, findsNothing);
    expect(tester.binding.hasScheduledFrame, isFalse);

    await pumpLayer(tester, withCubit: false);
    expect(painter, findsNothing);
    expect(find.text('главная'), findsOneWidget);
  });

  testWidgets('приложение в фоне — тикер стоит, вернулось — снова идёт', (
    WidgetTester tester,
  ) async {
    await pumpLayer(tester);

    void go(List<AppLifecycleState> states) {
      for (final AppLifecycleState s in states) {
        tester.binding.handleAppLifecycleStateChanged(s);
      }
    }

    go(<AppLifecycleState>[
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]);
    await tester.pump();
    expect(tester.binding.hasScheduledFrame, isFalse);

    go(<AppLifecycleState>[
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]);
    await tester.pump();
    expect(tester.binding.hasScheduledFrame, isTrue);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('конфетти без фона: летит 1,2 с и тикер останавливается', (
    WidgetTester tester,
  ) async {
    final SceneController controller = SceneController();
    await pumpLayer(tester, kind: SceneKind.none, controller: controller);
    expect(tester.binding.hasScheduledFrame, isFalse);

    controller.confetti(const Offset(200, 300));
    await tester.pump();
    final ScenePainter scene =
        tester.widget<CustomPaint>(painter).foregroundPainter! as ScenePainter;
    expect(scene.field.bursts, isNotEmpty);
    expect(tester.binding.hasScheduledFrame, isTrue);

    for (int i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(scene.field.bursts, isEmpty);
    expect(tester.binding.hasScheduledFrame, isFalse);
  });
}
