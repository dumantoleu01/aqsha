import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/merchant_rules/presentation/merchant_rules_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../capture/capture_test_env.dart';
import '../capture/capture_widget_harness.dart';

void main() {
  late CaptureTestEnv env;
  late int food;
  late int cafe;

  setUp(() async {
    env = CaptureTestEnv();
    await registerCaptureScreens(env);
    food = await env.categoryId('Продукты', EntryType.expense);
    cafe = await env.categoryId('Кафе и рестораны', EntryType.expense);
    await env.rules.remember(key: 'magnum', categoryId: food);
    await env.rules.remember(key: 'magnum', categoryId: food);
    await env.rules.remember(key: 'coffee boom', categoryId: cafe);
  });

  testWidgets('список, поиск, смена категории и удаление свайпом', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(captureApp(const MerchantRulesScreen()));
    await pumpFor(tester);

    expect(find.text('Magnum'), findsOneWidget);
    expect(find.text('→ Продукты'), findsOneWidget);
    expect(find.text('2×'), findsOneWidget);
    expect(find.text('Coffee Boom'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'COFFEE');
    await pumpFor(tester);
    expect(find.text('Magnum'), findsNothing);
    await tester.enterText(find.byType(TextField), '');
    await pumpFor(tester);

    await tester.tap(find.text('Magnum'));
    await pumpFor(tester);
    expect(find.text('Категория для «Magnum»'), findsOneWidget);
    await tester.tap(find.text('Кафе и рестораны').last);
    await pumpFor(tester);
    expect(find.text('→ Кафе и рестораны'), findsNWidgets(2));
    expect(
      await tester.runAsync(() => env.rules.findCategoryId('magnum')),
      cafe,
    );

    await tester.drag(find.text('Coffee Boom'), const Offset(-600, 0));
    await pumpFor(tester);
    expect(find.text('Coffee Boom'), findsNothing);
    expect(find.text('Место «Coffee Boom» удалено'), findsOneWidget);
    expect(
      await tester.runAsync(() => env.rules.findCategoryId('coffee boom')),
      isNull,
    );

    await disposeScreen(tester, env);
  });

  testWidgets('новое правило появляется с пометкой «новое»', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      captureApp(const MerchantRulesScreen(), reduceMotion: false),
    );
    await pumpFor(tester);
    await tester.runAsync(
      () => env.rules.remember(key: 'arbuz kz', categoryId: food),
    );
    await pumpFor(tester);

    expect(find.text('Arbuz Kz'), findsOneWidget);
    expect(find.text('новое'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await disposeScreen(tester, env);
  });
}
