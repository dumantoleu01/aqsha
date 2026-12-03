import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/capture/data/shortcuts_launcher.dart';
import 'package:aqsha/features/capture/presentation/ios_setup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'capture_test_env.dart';
import 'capture_widget_harness.dart';

void main() {
  late CaptureTestEnv env;
  late List<Uri> opened;

  setUp(() async {
    env = CaptureTestEnv();
    await registerCaptureScreens(env);
    opened = <Uri>[];
    getIt.registerSingleton<ShortcutsLauncher>(
      ShortcutsLauncher.withLauncher((Uri uri) async {
        opened.add(uri);
        return false;
      }),
    );
  });

  GoRouter router() => GoRouter(
    initialLocation: '/setup',
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (_, _) => const Scaffold(body: Text('Автозахват')),
        routes: <RouteBase>[
          GoRoute(path: 'setup', builder: (_, _) => const IosSetupScreen()),
        ],
      ),
    ],
  );

  Future<void> next(WidgetTester tester) async {
    await tester.tap(find.text('Далее'));
    await pumpFor(tester);
  }

  testWidgets('4 шага: «Команды», поля действия, счёт для карты, «Готово»', (
    WidgetTester tester,
  ) async {
    final int kaspi = (await tester.runAsync(
      () => env.account('Kaspi Gold', AccountType.card),
    ))!;
    await tester.pumpWidget(captureApp(null, router: router()));
    await pumpFor(tester);

    expect(find.text('ШАГ 1 ИЗ 4'), findsOneWidget);
    expect(find.text('iPhone с iOS 26 или новее'), findsOneWidget);
    expect(find.text('Открыть «Быстрые команды»'), findsNothing);

    await next(tester);
    expect(find.text('Выберите «Кошелёк»'), findsWidgets);
    expect(find.text('Кошелёк'), findsOneWidget);
    await tester.tap(find.text('Открыть «Быстрые команды»'));
    await pumpFor(tester);
    expect(opened, <Uri>[
      ShortcutsLauncher.createAutomation,
      ShortcutsLauncher.shortcutsApp,
    ]);
    expect(
      find.textContaining('Не удалось открыть «Быстрые команды»'),
      findsOneWidget,
    );

    await next(tester);
    expect(find.text('Записать в Aqsha'), findsOneWidget);
    expect(find.text('Записать пуш банка в Aqsha'), findsOneWidget);
    expect(find.text('Ввод команды'), findsNWidgets(6));

    await next(tester);
    expect(find.text('ШАГ 4 ИЗ 4'), findsOneWidget);
    await tester.tap(find.text('Определить автоматически').first);
    await pumpFor(tester);
    await tester.tap(find.text('Kaspi Gold').last);
    await pumpFor(tester);
    expect(
      await tester.runAsync(() => env.sources.findAccountId('kaspi gold')),
      kaspi,
    );

    await tester.tap(find.text('Готово'));
    await pumpFor(tester);
    expect(find.text('Автозахват'), findsOneWidget);
    await disposeScreen(tester, env);
  });

  testWidgets('анимации «Команд» и прогресса идут без ошибок', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      captureApp(null, router: router(), reduceMotion: false),
    );
    await pumpFor(tester);
    await next(tester);
    await pumpFor(tester, steps: 40);
    expect(find.text('Кошелёк'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await disposeScreen(tester, env);
  });
}
