import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/features/import/presentation/cubit/statement_import_cubit.dart';
import 'package:aqsha/features/import/presentation/statement_import_screen.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'freedom_cards_test.dart' show threeCards;
import 'statement_test_env.dart';

void main() {
  late StatementTestEnv env;

  setUp(() async {
    env = await StatementTestEnv.create();
    await getIt.reset();
    getIt.registerFactory<StatementImportCubit>(env.cubit);
  });
  tearDown(() async {
    await getIt.reset();
    await env.db.close();
  });

  Widget app() => MaterialApp.router(
    theme: AppTheme.light,
    locale: const Locale('ru'),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    routerConfig: GoRouter(
      initialLocation: '/import',
      routes: <RouteBase>[
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(body: Text('Настройки')),
          routes: <RouteBase>[
            GoRoute(
              path: 'import',
              builder: (_, _) => const StatementImportScreen(),
            ),
          ],
        ),
      ],
    ),
  );

  /// База живёт в настоящем времени — даём ей отработать между кадрами.
  Future<void> settle(WidgetTester tester) async {
    for (int i = 0; i < 5; i++) {
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump();
    }
  }

  testWidgets('«Выбрать PDF» → строки → «Импортировать (7)» → сообщение', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(app());
    await tester.pump();
    expect(find.text('Выбрать PDF'), findsOneWidget);

    await tester.tap(find.text('Выбрать PDF'));
    await settle(tester);
    expect(find.text('COFFEE HUB ASTANA KZ'), findsOneWidget);
    expect(find.text('Freedom'), findsOneWidget);
    expect(find.text('Импортировать (7)'), findsOneWidget);

    await tester.tap(find.byType(Checkbox).first);
    await tester.pump();
    expect(find.text('Импортировать (6)'), findsOneWidget);

    await tester.tap(find.text('Импортировать (6)'));
    await settle(tester);
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Импортировано операций: 6'), findsOneWidget);
    expect(find.text('Настройки'), findsOneWidget);
    final List<TransactionRow> saved = (await tester.runAsync(env.rows))!;
    expect(saved, hasLength(6));
  });

  testWidgets('не PDF — текст ошибки над кнопкой', (WidgetTester tester) async {
    env.files.picked = fakePdf.sublist(1);
    await tester.pumpWidget(app());
    await tester.tap(find.text('Выбрать PDF'));
    await settle(tester);
    expect(find.text('Не удалось распознать операции в файле'), findsOneWidget);
    expect(find.text('Выбрать PDF'), findsOneWidget);
  });

  testWidgets('три карты: заголовок с остатком банка, «Создать», переводы, '
      'итог «создано счетов: 3»', (WidgetTester tester) async {
    env.reader.text = threeCards;
    tester.view.physicalSize = const Size(1080, 4000);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(app());
    await tester.tap(find.text('Выбрать PDF'));
    await settle(tester);
    expect(find.text('Super Card ••1111'), findsOneWidget);
    expect(find.textContaining('в банке 929,46'), findsOneWidget);
    expect(find.text('+ Создать «Freedom ••1111»'), findsOneWidget);
    expect(find.text('с ••2222'), findsWidgets);

    await tester.tap(find.text('Импорт: операций 33, переводов 12'));
    await settle(tester);
    await tester.pump(const Duration(milliseconds: 500));
    expect(
      find.text(
        'Импортировано операций: 33, переводов: 12, создано счетов: 3',
      ),
      findsOneWidget,
    );
  });
}
