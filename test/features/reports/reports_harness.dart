// Стенд «Отчётов»: зависимости на in-memory БД, записи за декабрь и
// ноябрь 2026, свой роутер и кадр экрана в нужном стиле. «Сегодня» —
// 17 декабря 2026.
import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/accounts/domain/accounts_repository.dart';
import 'package:aqsha/features/budgets/data/budgets_repository_impl.dart';
import 'package:aqsha/features/budgets/domain/budgets_repository.dart';
import 'package:aqsha/features/budgets/presentation/cubit/budgets_cubit.dart';
import 'package:aqsha/features/budgets/presentation/cubit/overall_budget_form_cubit.dart';
import 'package:aqsha/features/budgets/presentation/overall_budget_form_screen.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/categories/domain/categories_repository.dart';
import 'package:aqsha/features/reports/presentation/cubit/charts_cubit.dart';
import 'package:aqsha/features/reports/presentation/cubit/year_stats_cubit.dart';
import 'package:aqsha/features/reports/presentation/reports_screen.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/transaction_filter.dart';
import 'package:aqsha/features/transactions/domain/transactions_repository.dart';
import 'package:aqsha/features/transactions/presentation/cubit/transaction_search_cubit.dart';
import 'package:aqsha/features/transactions/presentation/transaction_search_screen.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

/// «Сегодня» в тестах «Отчётов».
final DateTime reportsNow = DateTime(2026, 12, 17, 14);

/// Зависимости и записи: декабрь — зарплата 450 000, продукты 6 000 (3-го),
/// такси 2 000 (5-го); ноябрь — продукты 4 000 (5-го).
Future<void> setUpReports() async {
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
    ..registerLazySingleton<BudgetsRepository>(
      () => BudgetsRepositoryImpl(getIt()),
    )
    ..registerFactory<ChartsCubit>(
      () => ChartsCubit(getIt(), clock: () => reportsNow),
    )
    ..registerFactory<YearStatsCubit>(
      () => YearStatsCubit(getIt(), clock: () => reportsNow),
    )
    ..registerFactory<BudgetsCubit>(
      () => BudgetsCubit(getIt(), clock: () => reportsNow),
    )
    ..registerFactory<OverallBudgetFormCubit>(
      () => OverallBudgetFormCubit(getIt()),
    )
    ..registerFactory<TransactionSearchCubit>(
      () => TransactionSearchCubit(getIt(), getIt(), getIt()),
    );
  final int account = await db
      .into(db.accounts)
      .insert(AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card));
  final List<CategoryRow> cats = await db.select(db.categories).get();
  int cat(String ru) => cats.firstWhere((CategoryRow c) => c.nameRu == ru).id;
  Future<void> add(DateTime date, int tenge, String ru, EntryType type) =>
      getIt<TransactionsRepository>().createTransaction(
        accountId: account,
        categoryId: cat(ru),
        amountMinor: tenge * 100,
        type: type,
        date: date,
        merchant: ru == 'Продукты' ? 'MAGNUM' : null,
      );
  await add(DateTime(2026, 12, 1, 9), 450000, 'Зарплата', EntryType.income);
  await add(DateTime(2026, 12, 3, 10), 6000, 'Продукты', EntryType.expense);
  await add(DateTime(2026, 12, 5, 10), 2000, 'Транспорт', EntryType.expense);
  await add(DateTime(2026, 11, 5, 10), 4000, 'Продукты', EntryType.expense);
}

Future<void> tearDownReports() async {
  await getIt<AppDatabase>().close();
  await getIt.reset();
}

/// «Отчёты» со своим роутером: поиск, форма общего бюджета, заглушки
/// «Операций» и нового бюджета.
Future<void> pumpReports(
  WidgetTester tester, {
  AppSkin skin = AppSkin.tun,
  Brightness brightness = Brightness.light,
}) async {
  final GoRouter router = GoRouter(
    initialLocation: '/reports',
    routes: <RouteBase>[
      GoRoute(
        path: '/reports',
        builder: (_, _) => const ReportsScreen(),
        routes: <RouteBase>[
          GoRoute(
            path: 'budgets/overall',
            builder: (_, _) => const OverallBudgetFormScreen(),
          ),
          GoRoute(path: 'budgets/new', builder: (_, _) => const Text('бюджет')),
        ],
      ),
      GoRoute(
        path: '/transactions',
        builder: (_, GoRouterState s) => Text('операции ${s.uri}'),
        routes: <RouteBase>[
          GoRoute(
            path: 'search',
            builder: (_, GoRouterState s) =>
                TransactionSearchScreen(initial: s.extra as TransactionFilter?),
          ),
        ],
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    MaterialApp.router(
      theme: AppTheme.of(skin, brightness),
      locale: const Locale('ru'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      routerConfig: router,
    ),
  );
  await settleReports(tester);
}

/// Разовым запросам drift нужен настоящий тик, дальше — кадры.
Future<void> settleReports(WidgetTester tester) async {
  for (int i = 0; i < 6; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
  await tester.pumpAndSettle();
}

Future<void> unmountReports(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 1));
}
