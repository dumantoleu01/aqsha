import 'dart:math';

import 'package:aqsha/core/scene/live_effects_cubit.dart';
import 'package:aqsha/core/scene/scene_kind.dart';
import 'package:aqsha/core/scene/scene_layer.dart';
import 'package:aqsha/core/scene/snow_caps.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/ui/live_amount.dart';
import 'package:aqsha/features/dashboard/domain/garland.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/garland_view.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/jana_jyl_block.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'signature_harness.dart';

void main() {
  const AppSkin jana = AppSkin.janaJyl;

  testWidgets('месяц, сумма со снегом, плашка темпа и гирлянда дней', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await pumpSignature(
      tester,
      jana,
      JanaJylBlock(
        // Темп дня 1 000 ₸: 1-го — 1 000 ₸ (в темпе), 4-го — 500 ₸.
        overview: signatureOverview(budgets: const <int, int>{1: 3100000}),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Декабрь · потрачено'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(r'^1\s500\s₸$')), findsOneWidget);
    expect(tester.widget<LiveAmount>(find.byType(LiveAmount)).snow, isTrue);
    expect(findMoneyText('на 2 500 ₸ меньше темпа'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('^Гирлянда дней')), findsOneWidget);

    final GarlandView garland = tester.widget(find.byType(GarlandView));
    expect(garland.bulbs, hasLength(31));
    expect(garland.bulbs.take(4), everyElement(Bulb.lit));
    expect(garland.bulbs[4], Bulb.unlit);
    semantics.dispose();
  });

  testWidgets('день выше темпа на гирлянде — красная лампочка', (
    WidgetTester tester,
  ) async {
    await pumpSignature(
      tester,
      jana,
      JanaJylBlock(
        overview: signatureOverview(
          byDay: const <int, int>{2: 900000},
          budgets: const <int, int>{1: 3100000},
        ),
      ),
    );
    await tester.pumpAndSettle();
    final GarlandView garland = tester.widget(find.byType(GarlandView));
    expect(garland.bulbs[1], Bulb.over);
  });

  testWidgets('в снежной сцене: на цифрах шапки, гирлянда мерцает со сценой', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final LiveEffectsCubit effects = LiveEffectsCubit(
      await SharedPreferences.getInstance(),
    );
    addTearDown(effects.close);
    await pumpSignature(
      tester,
      jana,
      BlocProvider<LiveEffectsCubit>.value(
        value: effects,
        child: SizedBox(
          height: 600,
          child: SceneLayer(
            kind: SceneKind.snow,
            random: Random(4),
            child: JanaJylBlock(overview: signatureOverview()),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(
      find.byWidgetPredicate(
        (Widget w) => w is CustomPaint && w.foregroundPainter is SnowCapsPainter,
      ),
      findsOneWidget,
    );
    final CustomPaint lights = tester.widget(
      find.descendant(
        of: find.byType(GarlandView),
        matching: find.byType(CustomPaint),
      ),
    );
    expect((lights.painter! as GarlandPainter).time, isNotNull);
    await tester.pumpWidget(const SizedBox());
  });
}
