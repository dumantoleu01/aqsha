import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/scene/live_effects_cubit.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/merchant_rules/data/merchant_rules_repository_impl.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/transaction.dart';
import 'package:aqsha/features/transactions/presentation/cubit/transaction_form_cubit.dart';
import 'package:aqsha/features/transactions/presentation/transaction_form_screen.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late AppDatabase db;
  late TransactionsRepositoryImpl tx;
  late int gold;
  late int cash;

  setUp(() async {
    await getIt.reset();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    tx = TransactionsRepositoryImpl(db);
    getIt.registerFactory<TransactionFormCubit>(
      () => TransactionFormCubit(
        tx,
        AccountsRepositoryImpl(db),
        CategoriesRepositoryImpl(db),
        MerchantRulesRepositoryImpl(db),
      ),
    );
    gold = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi Gold', type: AccountType.card),
        );
    cash = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Наличные', type: AccountType.cash),
        );
  });

  tearDown(() async {
    await db.close();
    await getIt.reset();
  });

  Future<void> settle(WidgetTester tester) async {
    for (int i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.pumpAndSettle();
  }

  Future<void> open(
    WidgetTester tester,
    String location, {
    AppSkin skin = AppSkin.tun,
    LiveEffectsCubit? effects,
  }) async {
    tester.view
      ..physicalSize = const Size(390 * 3, 844 * 3)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final GoRouter router = GoRouter(
      initialLocation: '/transactions',
      routes: <RouteBase>[
        GoRoute(
          path: '/transactions',
          builder: (_, _) => const Scaffold(body: Text('лента')),
          routes: <RouteBase>[
            GoRoute(
              path: 'new',
              builder: (_, _) => const TransactionFormScreen(),
            ),
            GoRoute(
              path: ':id',
              builder: (_, GoRouterState s) => TransactionFormScreen(
                transactionId: int.parse(s.pathParameters['id']!),
              ),
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    final Widget app = MaterialApp.router(
      theme: AppTheme.of(skin, Brightness.light),
      locale: const Locale('ru'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      routerConfig: router,
    );
    await tester.pumpWidget(
      effects == null
          ? app
          : BlocProvider<LiveEffectsCubit>.value(value: effects, child: app),
    );
    router.push(location);
    await settle(tester);
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  }

  Future<List<Transaction>> saved() async {
    final List<TransactionRow> rows = await db.select(db.transactions).get();
    return <Transaction>[
      for (final TransactionRow r in rows) (await tx.findById(r.id))!,
    ];
  }

  testWidgets('правка: поля предзаполнены, «Сохранить» — обратно в ленту', (
    WidgetTester tester,
  ) async {
    late int id;
    await tester.runAsync(() async {
      id = await tx.createTransaction(
        accountId: gold,
        amountMinor: 350000,
        type: EntryType.expense,
        date: DateTime(2026, 11, 30, 19, 40),
        merchant: 'MAGNUM',
        note: 'обед',
        source: TransactionSource.walletPay,
      );
    });
    await open(tester, '/transactions/$id');

    expect(find.text('Операция'), findsOneWidget);
    expect(find.widgetWithText(TextField, '3500'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'обед'), findsOneWidget);
    expect(find.textContaining('MAGNUM · Apple Pay'), findsOneWidget);
    expect(find.text('Удалить операцию'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, '3500'), '4200');
    await tester.tap(find.text('Сохранить'));
    await settle(tester);

    expect(find.text('лента'), findsOneWidget);
    final Transaction t = (await tester.runAsync(saved))!.single;
    expect((t.amountMinor, t.source), (420000, TransactionSource.walletPay));
    await unmount(tester);
  });

  testWidgets('удаление — с подтверждением', (WidgetTester tester) async {
    late int id;
    await tester.runAsync(() async {
      id = await tx.createTransaction(
        accountId: gold,
        amountMinor: 1000,
        type: EntryType.income,
        date: DateTime(2026, 12, 1),
      );
    });
    await open(tester, '/transactions/$id');

    await tester.ensureVisible(find.text('Удалить операцию'));
    await tester.tap(find.text('Удалить операцию'));
    await tester.pumpAndSettle();
    expect(find.text('Удалить операцию?'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Удалить'));
    await settle(tester);

    expect(find.text('лента'), findsOneWidget);
    expect(await tester.runAsync(saved), isEmpty);
    await unmount(tester);
  });

  testWidgets('перевод: со счёта → на счёт, остаток «после», без категорий', (
    WidgetTester tester,
  ) async {
    await open(tester, '/transactions/new');
    expect(find.text('КАТЕГОРИЯ'), findsOneWidget);

    await tester.tap(find.text('Перевод'));
    await tester.pumpAndSettle();
    expect(find.text('СО СЧЁТА'), findsOneWidget);
    expect(find.text('НА СЧЁТ'), findsOneWidget);
    expect(find.text('КАТЕГОРИЯ'), findsNothing);

    await tester.enterText(find.byType(TextField).first, '500');
    await tester.pumpAndSettle();
    expect(find.textContaining(RegExp(r'после: [−-]500\s₸')), findsOneWidget);

    await tester.tap(find.text('Сохранить'));
    await settle(tester);
    final Transaction t = (await tester.runAsync(saved))!.single;
    expect(
      (t.type, t.accountId, t.transferAccountId, t.amountMinor),
      (EntryType.transfer, gold, cash, 50000),
    );
    await unmount(tester);
  });

  testWidgets('«Қара»: после новой записи — «Записано», потом лента', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final LiveEffectsCubit effects = LiveEffectsCubit(
      (await tester.runAsync(SharedPreferences.getInstance))!,
    );
    addTearDown(effects.close);
    await open(
      tester,
      '/transactions/new',
      skin: AppSkin.qara,
      effects: effects,
    );

    await tester.tap(find.text('Перевод'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, '500');
    await tester.tap(find.text('Сохранить'));
    for (int i = 0; i < 4; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }

    expect(find.text('Записано'), findsOneWidget);
    expect(find.textContaining('Перевод'), findsWidgets);

    await tester.pumpAndSettle();
    expect(find.text('Записано'), findsNothing);
    expect(find.text('лента'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('«Түн» — без «Записано», сразу лента', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final LiveEffectsCubit effects = LiveEffectsCubit(
      (await tester.runAsync(SharedPreferences.getInstance))!,
    );
    addTearDown(effects.close);
    await open(tester, '/transactions/new', effects: effects);

    await tester.tap(find.text('Перевод'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, '500');
    await tester.tap(find.text('Сохранить'));
    await settle(tester);

    expect(find.text('Записано'), findsNothing);
    expect(find.text('лента'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('переход на правку другой операции — её поля', (
    WidgetTester tester,
  ) async {
    late int first;
    late int second;
    await tester.runAsync(() async {
      Future<int> add(int amount) => tx.createTransaction(
        accountId: gold,
        amountMinor: amount,
        type: EntryType.expense,
        date: DateTime(2026, 12, 1),
      );
      first = await add(100000);
      second = await add(250000);
    });
    // Страница маршрута та же, меняется только id (так go_router
    // переиспользует страницу `/transactions/:id` внутри shell).
    Widget app(int id) => MaterialApp(
      theme: AppTheme.of(AppSkin.tun, Brightness.light),
      locale: const Locale('ru'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: TransactionFormScreen(transactionId: id),
    );
    await tester.pumpWidget(app(first));
    await settle(tester);
    expect(find.widgetWithText(TextField, '1000'), findsOneWidget);

    await tester.pumpWidget(app(second));
    await settle(tester);

    expect(find.widgetWithText(TextField, '2500'), findsOneWidget);
    await unmount(tester);
  });
}
