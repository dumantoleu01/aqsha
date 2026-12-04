import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/features/capture/data/capture_settings_repository_impl.dart';
import 'package:aqsha/features/capture/domain/capture_settings.dart';
import 'package:aqsha/features/capture/presentation/auto_capture_screen.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'capture_test_env.dart';
import 'capture_widget_harness.dart';

void main() {
  late CaptureTestEnv env;
  late CaptureSettingsRepositoryImpl settings;
  late int accountId;
  late int food;
  late int cafe;

  setUp(() async {
    env = CaptureTestEnv();
    settings = await registerCaptureScreens(env);
    accountId = await env.account('Kaspi Gold', AccountType.card);
    food = await env.categoryId('Продукты', EntryType.expense);
    cafe = await env.categoryId('Кафе и рестораны', EntryType.expense);
  });

  Future<int> draft(WidgetTester tester) async => (await tester.runAsync(
    () => TransactionsRepositoryImpl(env.db).createTransaction(
      accountId: accountId,
      categoryId: food,
      amountMinor: 125000,
      type: EntryType.expense,
      date: DateTime.now().subtract(const Duration(minutes: 2)),
      merchant: 'MAGNUM',
      status: TransactionStatus.draft,
      source: TransactionSource.walletPay,
    ),
  ))!;

  Future<TransactionRow> row(WidgetTester tester, int id) async =>
      (await tester.runAsync(
        env.transactions,
      ))!.firstWhere((TransactionRow r) => r.id == id);

  testWidgets(
    'выбор категории → галочка: подтверждено, место запомнено; «Отменить» возвращает',
    (WidgetTester tester) async {
      final int id = await draft(tester);
      await tester.pumpWidget(captureApp(const AutoCaptureScreen()));
      await pumpFor(tester);

      expect(find.text('MAGNUM'), findsOneWidget);
      expect(find.text('Apple Pay'), findsOneWidget);
      expect(
        find.text('Автозапись работает · последняя 2 мин назад'),
        findsOneWidget,
      );

      await tester.tap(find.text('Ещё'));
      await pumpFor(tester);
      await tester.tap(find.text('Кафе и рестораны').last);
      await pumpFor(tester);
      await tester.tap(find.byTooltip('Подтвердить'));
      await pumpFor(tester);

      expect(find.text('Записано в «Кафе и рестораны»'), findsOneWidget);
      expect(find.text('MAGNUM'), findsNothing);
      final TransactionRow confirmed = await row(tester, id);
      expect(confirmed.status, TransactionStatus.confirmed);
      expect(confirmed.categoryId, cafe);
      expect(
        await tester.runAsync(() => env.rules.findCategoryId('magnum')),
        cafe,
      );

      await tester.tap(find.text('Отменить'));
      await pumpFor(tester);
      expect(find.text('MAGNUM'), findsOneWidget);
      final TransactionRow reverted = await row(tester, id);
      expect(reverted.status, TransactionStatus.draft);
      expect(reverted.categoryId, food);

      await disposeScreen(tester, env);
    },
  );

  testWidgets('тап по оплате открывает её правку', (WidgetTester tester) async {
    final int id = await draft(tester);
    final GoRouter router = GoRouter(
      initialLocation: '/settings/capture',
      routes: <RouteBase>[
        GoRoute(
          path: '/settings/capture',
          builder: (_, _) => const AutoCaptureScreen(),
          routes: <RouteBase>[
            GoRoute(
              path: 'payment/:id',
              builder: (_, GoRouterState s) =>
                  Text('правка ${s.pathParameters['id']}'),
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(captureApp(null, router: router));
    await pumpFor(tester);

    await tester.tap(find.text('MAGNUM'));
    await pumpFor(tester);

    expect(find.text('правка $id'), findsOneWidget);
    await disposeScreen(tester, env);
  });

  testWidgets('iOS: настройка, «Мои места», режим окошка и «Записано»', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(captureApp(const AutoCaptureScreen()));
    await pumpFor(tester);

    expect(find.text('Настроить автозапись'), findsOneWidget);
    expect(find.text('Мои места'), findsOneWidget);
    expect(find.text('Автозаписей пока не было'), findsOneWidget);
    expect(find.text('для проверки'), findsOneWidget);

    for (final String label in <String>[
      'Системный список',
      'Показывать «Записано»',
    ]) {
      await tester.ensureVisible(find.text(label));
      await pumpFor(tester);
      await tester.tap(find.text(label));
      await pumpFor(tester);
    }

    expect(
      settings.current,
      const CaptureSettings(
        popupMode: CapturePopupMode.choice,
        showRecordedToast: false,
      ),
    );
    await disposeScreen(tester, env);
  });

  testWidgets('тёмная тема с анимациями строится без ошибок', (
    WidgetTester tester,
  ) async {
    await draft(tester);
    await tester.pumpWidget(
      captureApp(
        const AutoCaptureScreen(),
        reduceMotion: false,
        theme: AppTheme.dark,
      ),
    );
    for (int i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.text('MAGNUM'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await disposeScreen(tester, env);
  });
}
