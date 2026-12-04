import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/core/ui/highlighted_text.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/transactions_repository.dart';
import 'package:aqsha/features/transactions/presentation/cubit/transaction_search_cubit.dart';
import 'package:aqsha/features/transactions/presentation/transaction_search_screen.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  late int taxi;

  setUp(() async {
    await getIt.reset();
    final AppDatabase db = AppDatabase.forTesting(NativeDatabase.memory());
    final TransactionsRepositoryImpl tx = TransactionsRepositoryImpl(db);
    getIt
      ..registerSingleton<AppDatabase>(db)
      ..registerSingleton<TransactionsRepository>(tx)
      ..registerFactory<TransactionSearchCubit>(
        () => TransactionSearchCubit(
          tx,
          AccountsRepositoryImpl(db),
          CategoriesRepositoryImpl(db),
          debounce: const Duration(milliseconds: 50),
        ),
      );
    Future<int> account(String name) => db
        .into(db.accounts)
        .insert(AccountsCompanion.insert(name: name, type: AccountType.card));
    final int gold = await account('Kaspi Gold');
    final int halyk = await account('Halyk');
    final List<CategoryRow> cats = await db.select(db.categories).get();
    final int transport = cats
        .firstWhere((CategoryRow c) => c.nameRu == 'Транспорт')
        .id;
    Future<int> add(
      DateTime date,
      int tenge,
      String note, {
      int? account,
      TransactionSource source = TransactionSource.walletPay,
    }) => tx.createTransaction(
      accountId: account ?? gold,
      categoryId: transport,
      amountMinor: tenge * 100,
      type: EntryType.expense,
      date: date,
      note: note,
      source: source,
    );
    taxi = await add(DateTime(2026, 12, 17, 9), 1890, 'такси до работы');
    await add(DateTime(2026, 12, 15, 20), 2100, 'такси домой');
    await add(
      DateTime(2026, 11, 27, 7),
      2250,
      'такси на вокзал',
      account: halyk,
      source: TransactionSource.manual,
    );
  });

  tearDown(() async {
    await getIt<AppDatabase>().close();
    await getIt.reset();
  });

  Future<void> settle(WidgetTester tester) async {
    for (int i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.pumpAndSettle();
  }

  Future<void> pumpSearch(WidgetTester tester) async {
    final GoRouter router = GoRouter(
      initialLocation: '/start',
      routes: <RouteBase>[
        GoRoute(path: '/start', builder: (_, _) => const Text('операции')),
        GoRoute(
          path: '/search',
          builder: (_, _) => const TransactionSearchScreen(),
        ),
        GoRoute(
          path: '/transactions/:id',
          builder: (_, GoRouterState s) =>
              Text('правка ${s.pathParameters['id']}'),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.of(AppSkin.tun, Brightness.light),
        locale: const Locale('ru'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        routerConfig: router,
      ),
    );
    router.push('/search');
    await settle(tester);
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  }

  Finder money(String pattern) =>
      find.textContaining(RegExp('^${pattern.replaceAll(' ', r'\s')}\$'));

  testWidgets('строка ввода с автофокусом и подсказкой', (
    WidgetTester tester,
  ) async {
    await pumpSearch(tester);

    final EditableText field = tester.widget<EditableText>(
      find.byType(EditableText),
    );
    expect(field.focusNode.hasFocus, isTrue);
    expect(find.textContaining('сразу во всех месяцах'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('«такси»: по всем месяцам, группы по месяцам, итог, подсветка', (
    WidgetTester tester,
  ) async {
    await pumpSearch(tester);

    await tester.enterText(find.byType(TextField), 'такси');
    await settle(tester);

    expect(find.text('Найдено 3 · за все месяцы'), findsOneWidget);
    expect(money('− 6 240 ₸'), findsOneWidget);
    expect(find.text('ДЕКАБРЬ 2026'), findsOneWidget);
    expect(find.text('НОЯБРЬ 2026'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (Widget w) =>
            w is HighlightedText &&
            w.text == 'такси до работы' &&
            w.query == 'такси',
      ),
      findsOneWidget,
    );
    await unmount(tester);
  });

  testWidgets('фильтр «Источник» в шторке; чип показывает выбор', (
    WidgetTester tester,
  ) async {
    await pumpSearch(tester);

    await tester.tap(find.text('Источник'));
    await settle(tester);
    await tester.tap(find.text('Apple Pay'));
    await tester.tap(find.text('Готово'));
    await settle(tester);

    expect(find.text('Источник: Apple Pay'), findsOneWidget);
    expect(find.text('Найдено 2 · за все месяцы'), findsOneWidget);

    await tester.tap(find.byTooltip('Убрать фильтр'));
    await settle(tester);
    expect(find.text('Источник'), findsOneWidget);
    expect(find.textContaining('Найдено'), findsNothing);
    await unmount(tester);
  });

  testWidgets('сумма «1890» находит 1 890 ₸; нет совпадений — «Ничего»', (
    WidgetTester tester,
  ) async {
    await pumpSearch(tester);

    await tester.enterText(find.byType(TextField), '1890');
    await settle(tester);
    expect(find.text('Найдено 1 · за все месяцы'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'самолёт');
    await settle(tester);
    expect(find.text('Ничего не нашлось'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('тап по найденному — правка; «Отмена» — назад', (
    WidgetTester tester,
  ) async {
    await pumpSearch(tester);

    await tester.enterText(find.byType(TextField), 'работы');
    await settle(tester);
    await tester.tap(find.text('такси до работы'));
    await settle(tester);
    expect(find.text('правка $taxi'), findsOneWidget);

    GoRouter.of(tester.element(find.text('правка $taxi'))).pop();
    await settle(tester);
    await tester.tap(find.text('Отмена'));
    await settle(tester);
    expect(find.text('операции'), findsOneWidget);
    await unmount(tester);
  });
}
