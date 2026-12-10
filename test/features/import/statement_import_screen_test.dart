import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/features/import/domain/build_statement_batch.dart';
import 'package:aqsha/features/import/domain/card_target.dart';
import 'package:aqsha/features/import/domain/preview_statement_import.dart';
import 'package:aqsha/features/import/domain/statement_group.dart';
import 'package:aqsha/features/import/presentation/cubit/statement_import_cubit.dart';
import 'package:aqsha/features/import/presentation/statement_import_screen.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'bank_transfers_test.dart' show kaspiText;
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
      find.text('Импортировано операций: 33, переводов: 12, создано счетов: 3'),
      findsOneWidget,
    );
  });

  testWidgets('новый счёт: плашка, «Изменить» — имя и цифры, занятые '
      'цифры — ошибка', (WidgetTester tester) async {
    env.reader.text = threeCards;
    tester.view.physicalSize = const Size(1080, 4000);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(app());
    await tester.tap(find.text('Выбрать PDF'));
    await settle(tester);
    expect(find.text('Новый счёт — создастся при импорте'), findsWidgets);
    expect(find.text('Freedom ••1111 · ••1111'), findsOneWidget);

    await tester.tap(find.text('Изменить').first);
    await tester.pumpAndSettle();
    final Finder name = find.byKey(const ValueKey<String>('new-account-name'));
    final Finder digits = find.byKey(
      const ValueKey<String>('new-account-digits'),
    );
    await tester.enterText(name, 'Super Card');
    await tester.enterText(digits, '2222');
    await tester.tap(find.text('Сохранить'));
    await tester.pump();
    expect(find.text('Эти цифры уже у счёта «Freedom ••2222»'), findsOneWidget);

    await tester.enterText(digits, '9999');
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    await settle(tester);
    expect(find.text('Super Card · ••9999'), findsOneWidget);
    expect(find.text('+ Создать «Super Card»'), findsOneWidget);
    expect(find.text('Freedom ••1111 · ••1111'), findsNothing);
  });

  testWidgets('Kaspi после записей Freedom: «с Freedom ••2222 · записан '
      '08.12 расходом», галочка отвязывает', (WidgetTester tester) async {
    await tester.runAsync(() async {
      final int second = await env.account('Freedom ••2222');
      for (final (int day, int amount) in <(int, int)>[
        (8, 1500000),
        (7, 3000000),
      ]) {
        await env.transactions.createTransaction(
          accountId: second,
          amountMinor: amount,
          type: EntryType.expense,
          date: DateTime(2026, 12, day),
          note: 'Перевод с карты на карту',
          source: TransactionSource.import,
        );
      }
    });
    env.reader.text = kaspiText;
    tester.view.physicalSize = const Size(1080, 4000);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(app());
    await tester.tap(find.text('Выбрать PDF'));
    await settle(tester);
    expect(find.text('с Freedom ••2222'), findsNWidgets(2));
    expect(find.text('записан 08.12 расходом'), findsOneWidget);
    expect(find.text('Импорт: операций 10, переводов 2'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.ancestor(
          of: find.text('записан 08.12 расходом'),
          matching: find.byType(ListTile),
        ),
        matching: find.byType(Checkbox),
      ),
    );
    await tester.pump();
    expect(find.text('Импорт: операций 11, переводов 1'), findsOneWidget);
    expect(find.byTooltip('Записать переводом'), findsOneWidget);
    // drift закрывает потоки таймером нулевой длины.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 1));
  });

  testWidgets('Kaspi в свой счёт: «Начальный остаток: 0 ₸ → 1 547,99 ₸», '
      'галочку можно снять', (WidgetTester tester) async {
    await tester.runAsync(() => env.account('Kaspi Gold'));
    env.reader.text = kaspiText;
    tester.view.physicalSize = const Size(1080, 4000);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(app());
    await tester.tap(find.text('Выбрать PDF'));
    await settle(tester);
    expect(find.text('Kaspi Gold ••4444'), findsOneWidget);
    expect(find.textContaining(RegExp(r'в банке 20\s802,59')), findsOneWidget);
    final Finder fix = find.textContaining(
      RegExp(r'^Начальный остаток: 0\s₸ → 1\s547,99\s₸$'),
    );
    expect(fix, findsOneWidget);
    expect(
      find.textContaining(
        RegExp(r'^чтобы на 30 ноября было как в банке: 1\s547,99\s₸$'),
      ),
      findsOneWidget,
    );
    final Finder box = find.descendant(
      of: find.ancestor(of: fix, matching: find.byType(CheckboxListTile)),
      matching: find.byType(Checkbox),
    );
    expect(tester.widget<Checkbox>(box).value, isTrue);
    await tester.tap(box);
    await tester.pump();
    expect(tester.widget<Checkbox>(box).value, isFalse);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 1));
  });

  testWidgets('строки уже записаны — «Поправить остаток» и сообщение', (
    WidgetTester tester,
  ) async {
    await tester.runAsync(() async {
      final int kaspi = await env.account('Kaspi Gold');
      final StatementPreviewData data = await env.preview(
        kaspiText,
        categories: await env.categories.watchCategories().first,
        accounts: await env.accounts.watchAccounts().first,
      );
      await env.store.save(
        buildStatementBatch(<StatementGroup>[
          for (final StatementGroup g in data.groups)
            g.copyWith(openingFix: null, target: CardTarget.existing(kaspi)),
        ], await env.accounts.watchAccounts().first),
      );
    });
    env.reader.text = kaspiText;
    tester.view.physicalSize = const Size(1080, 4000);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(app());
    await tester.tap(find.text('Выбрать PDF'));
    await settle(tester);
    expect(
      find.textContaining(RegExp(r'^Начальный остаток: 0\s₸ → 1\s547,99')),
      findsOneWidget,
    );
    await tester.tap(find.text('Поправить остаток'));
    await settle(tester);
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Начальный остаток поправлен'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 1));
  });
}
