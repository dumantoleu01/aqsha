// Стенд «Операций»: зависимости на in-memory БД, записи, кадр экрана
// в нужном стиле и поиск сумм. «Сегодня» — пятница, 4 декабря 2026.
import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/accounts/domain/accounts_repository.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/categories/domain/categories_repository.dart';
import 'package:aqsha/features/transactions/domain/bulk_edit_transactions.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/transactions_repository.dart';
import 'package:aqsha/features/transactions/presentation/cubit/month_picker_cubit.dart';
import 'package:aqsha/features/transactions/presentation/cubit/transactions_cubit.dart';
import 'package:aqsha/features/transactions/presentation/transactions_screen.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

/// «Сегодня» в тестах — пятница, 4 декабря 2026.
final DateTime ledgerNow = DateTime(2026, 12, 4, 15);

/// Зависимости «Операций» на in-memory БД и записи: 4 декабря — MAGNUM и
/// Coffee Boom, 3-го — зарплата и продукты (с заметкой, Apple Pay),
/// 20 ноября — Galmart. Возвращает id счёта «Наличные».
Future<int> setUpLedger() async {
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
      () => TransactionsCubit(
        getIt(),
        getIt(),
        getIt(),
        getIt(),
        clock: () => ledgerNow,
      ),
    )
    ..registerFactory<MonthPickerCubit>(
      () => MonthPickerCubit(getIt(), clock: () => ledgerNow),
    );
  final int account = await db
      .into(db.accounts)
      .insert(AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card));
  final int cash = await db
      .into(db.accounts)
      .insert(
        AccountsCompanion.insert(name: 'Наличные', type: AccountType.cash),
      );
  final int food = (await db.select(db.categories).get())
      .firstWhere((CategoryRow c) => c.nameRu == 'Продукты')
      .id;
  Future<void> add(
    int day,
    int hour,
    int tenge,
    String m,
    EntryType t, {
    int month = 12,
    String? note,
    int? categoryId,
    TransactionSource? source,
  }) => getIt<TransactionsRepository>().createTransaction(
    accountId: account,
    categoryId: categoryId,
    amountMinor: tenge * 100,
    type: t,
    date: DateTime(2026, month, day, hour),
    merchant: m,
    note: note,
    source: source,
  );
  await add(4, 2, 3500, 'MAGNUM', EntryType.expense);
  await add(4, 1, 1250, 'Coffee Boom', EntryType.expense);
  await add(3, 12, 450000, 'Зарплата', EntryType.income);
  await add(
    3,
    9,
    7990,
    'SMALL',
    EntryType.expense,
    note: 'продукты на неделю',
    categoryId: food,
    source: TransactionSource.walletPay,
  );
  await add(20, 9, 6100, 'Galmart', EntryType.expense, month: 11);
  return cash;
}

/// Закрыть БД и сбросить зависимости.
Future<void> tearDownLedger() async {
  await getIt<AppDatabase>().close();
  await getIt.reset();
}

Future<void> pumpScreen(WidgetTester tester, AppSkin skin) async {
  final GoRouter router = GoRouter(
    initialLocation: '/transactions',
    routes: <RouteBase>[
      GoRoute(
        path: '/transactions',
        builder: (_, _) => const TransactionsScreen(),
        routes: <RouteBase>[
          GoRoute(path: 'search', builder: (_, _) => const Text('поиск')),
          GoRoute(
            path: 'calendar',
            builder: (_, GoRouterState s) => Text(
              'календарь ${s.uri.queryParameters['month']}'
              '${s.uri.queryParameters['accounts'] ?? ''}',
            ),
          ),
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
