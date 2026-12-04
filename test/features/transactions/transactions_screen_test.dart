import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/core/ui/ornament_divider.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/accounts/domain/accounts_repository.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/categories/domain/categories_repository.dart';
import 'package:aqsha/features/transactions/domain/bulk_edit_transactions.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/transactions_repository.dart';
import 'package:aqsha/features/transactions/presentation/cubit/transactions_cubit.dart';
import 'package:aqsha/features/transactions/presentation/transactions_screen.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  late int cash;

  setUp(() async {
    await getIt.reset();
    final AppDatabase db = AppDatabase.forTesting(NativeDatabase.memory());
    getIt
      ..registerSingleton<AppDatabase>(db)
      ..registerLazySingleton<TransactionsRepository>(
        () => TransactionsRepositoryImpl(getIt()),
      )
      ..registerLazySingleton<AccountsRepository>(
        () => AccountsRepositoryImpl(getIt()),
      )
      ..registerLazySingleton<CategoriesRepository>(
        () => CategoriesRepositoryImpl(getIt()),
      )
      ..registerLazySingleton<BulkEditTransactions>(
        () => BulkEditTransactions(getIt()),
      )
      ..registerFactory<TransactionsCubit>(
        () => TransactionsCubit(getIt(), getIt(), getIt(), getIt()),
      );
    final int account = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card),
        );
    cash = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Наличные', type: AccountType.cash),
        );
    final DateTime now = DateTime.now();
    Future<void> add(int day, int hour, int tenge, String m, EntryType t) =>
        getIt<TransactionsRepository>().createTransaction(
          accountId: account,
          amountMinor: tenge * 100,
          type: t,
          date: DateTime(now.year, now.month, now.day - day, hour),
          merchant: m,
        );
    await add(0, 2, 3500, 'MAGNUM', EntryType.expense);
    await add(0, 1, 1250, 'Coffee Boom', EntryType.expense);
    await add(1, 12, 450000, 'Зарплата', EntryType.income);
    await add(1, 9, 7990, 'SMALL', EntryType.expense);
  });

  tearDown(() async {
    await getIt<AppDatabase>().close();
    await getIt.reset();
  });

  Future<void> pumpScreen(WidgetTester tester, AppSkin skin) async {
    final GoRouter router = GoRouter(
      initialLocation: '/transactions',
      routes: <RouteBase>[
        GoRoute(
          path: '/transactions',
          builder: (_, _) => const TransactionsScreen(),
          routes: <RouteBase>[
            GoRoute(
              path: ':id',
              builder: (_, GoRouterState s) =>
                  Text('правка ${s.pathParameters['id']}'),
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.of(skin, Brightness.light),
        locale: const Locale('ru'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        routerConfig: router,
      ),
    );
    for (int i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.pumpAndSettle();
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  }

  Finder money(String pattern) =>
      find.textContaining(RegExp('^${pattern.replaceAll(' ', r'\s')}\$'));

  Future<void> settle(WidgetTester tester) async {
    for (int i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.pumpAndSettle();
  }

  Finder inCard(String title) =>
      find.ancestor(of: find.text(title), matching: find.byType(Card));

  testWidgets('Түн: итог дня в заголовке, строки дня — в карточке', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, AppSkin.tun);

    expect(find.text('Сегодня'), findsOneWidget);
    expect(money('− 4 750 ₸'), findsOneWidget);
    expect(find.text('Вчера'), findsOneWidget);
    expect(money(r'\+ 442 010 ₸'), findsOneWidget);
    expect(inCard('MAGNUM'), findsOneWidget);
    expect(
      tester.widget<Card>(inCard('MAGNUM')),
      same(tester.widget<Card>(inCard('Coffee Boom'))),
    );
    expect(find.byType(OrnamentDivider), findsNothing);
    await unmount(tester);
  });

  testWidgets('Дала: заголовки дней антиквой и орнамент под заголовком', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, AppSkin.dala);

    expect(
      tester.widget<Text>(find.text('Сегодня')).style?.fontFamily,
      'Georgia',
    );
    expect(find.byType(OrnamentDivider), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('Классика: как раньше — без итога дня и без карточек', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, AppSkin.classic);

    expect(find.text('Сегодня'), findsOneWidget);
    expect(money('− 4 750 ₸'), findsNothing);
    expect(inCard('MAGNUM'), findsNothing);
    expect(find.byType(OrnamentDivider), findsNothing);
    await unmount(tester);
  });

  testWidgets('тап по записи открывает её правку', (WidgetTester tester) async {
    await pumpScreen(tester, AppSkin.tun);

    await tester.tap(find.text('MAGNUM'));
    await tester.pumpAndSettle();

    expect(find.text('правка 1'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('долгий тап — режим выбора; удаление с «Отменить»', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, AppSkin.tun);

    await tester.longPress(find.text('MAGNUM'));
    await tester.pumpAndSettle();
    expect(find.text('Выбрано: 1'), findsOneWidget);
    expect(find.text('Операция'), findsNothing); // кнопки «+» нет
    await tester.tap(find.text('Coffee Boom'));
    await tester.pumpAndSettle();
    expect(find.text('Выбрано: 2'), findsOneWidget);
    expect(money('на сумму − 4 750 ₸'), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, 'Удалить'));
    await tester.pumpAndSettle();
    expect(find.text('Удалить операции (2)?'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Удалить'));
    await settle(tester);
    expect(find.text('MAGNUM'), findsNothing);
    expect(find.text('Удалено операций: 2'), findsOneWidget);

    await tester.tap(find.text('Отменить'));
    await settle(tester);
    expect(find.text('MAGNUM'), findsOneWidget);
    expect(find.text('Выбрано: 2'), findsNothing);
    await unmount(tester);
  });

  testWidgets('в режиме выбора тап по дню выбирает весь день', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, AppSkin.tun);

    await tester.longPress(find.text('SMALL'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Сегодня'));
    await tester.pumpAndSettle();

    expect(find.text('Выбрано: 3'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('перевод: «со счёта → на счёт», сумма без знака', (
    WidgetTester tester,
  ) async {
    final DateTime now = DateTime.now();
    await getIt<TransactionsRepository>().createTransaction(
      accountId: 1,
      transferAccountId: cash,
      amountMinor: 5000000,
      type: EntryType.transfer,
      date: DateTime(now.year, now.month, now.day, 3),
    );
    await pumpScreen(tester, AppSkin.tun);

    expect(find.text('Kaspi → Наличные'), findsOneWidget);
    expect(money('50 000 ₸'), findsOneWidget);
    expect(money('− 4 750 ₸'), findsOneWidget); // итог дня без перевода
    await unmount(tester);
  });
}
