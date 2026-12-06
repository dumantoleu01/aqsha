import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/accounts/domain/accounts_repository.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/categories/domain/categories_repository.dart';
import 'package:aqsha/features/budgets/data/budgets_repository_impl.dart';
import 'package:aqsha/features/budgets/domain/budgets_repository.dart';
import 'package:aqsha/features/dashboard/data/analytics_repository_impl.dart';
import 'package:aqsha/features/dashboard/domain/analytics_repository.dart';
import 'package:aqsha/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:aqsha/features/dashboard/presentation/cubit/month_overview_cubit.dart';
import 'package:aqsha/features/dashboard/presentation/dashboard_screen.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/dala_month_block.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/jana_jyl_block.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/pop_today_block.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/qara_block.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/tauelsizdik_block.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/spend_calendar.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/tun_pace_block.dart';
import 'package:aqsha/features/payments/data/payday_settings_repository_impl.dart';
import 'package:aqsha/features/payments/data/payments_repository_impl.dart';
import 'package:aqsha/features/payments/domain/payday_settings_repository.dart';
import 'package:aqsha/features/payments/domain/payments_repository.dart';
import 'package:aqsha/features/payments/presentation/cubit/day_payments_cubit.dart';
import 'package:aqsha/features/payments/presentation/cubit/free_money_cubit.dart';
import 'package:aqsha/features/payments/presentation/widgets/free_until_payday_card.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/transactions_repository.dart';
import 'package:aqsha/features/transactions/presentation/cubit/day_entries_cubit.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:drift/native.dart';
import 'package:aqsha/core/scene/scene_kind.dart';
import 'package:aqsha/core/scene/scene_layer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    await getIt.reset();
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    getIt
      ..registerSingleton<PaydaySettingsRepository>(
        PaydaySettingsRepositoryImpl(prefs),
      )
      ..registerLazySingleton<PaymentsRepository>(
        () => PaymentsRepositoryImpl(getIt()),
      )
      ..registerLazySingleton<CategoriesRepository>(
        () => CategoriesRepositoryImpl(getIt()),
      )
      ..registerFactory<FreeMoneyCubit>(
        () => FreeMoneyCubit(getIt(), getIt(), getIt(), getIt(), getIt()),
      )
      ..registerFactory<DayPaymentsCubit>(() => DayPaymentsCubit(getIt()))
      ..registerSingleton<AppDatabase>(
        AppDatabase.forTesting(NativeDatabase.memory()),
      )
      ..registerLazySingleton<AccountsRepository>(
        () => AccountsRepositoryImpl(getIt()),
      )
      ..registerLazySingleton<AnalyticsRepository>(
        () => AnalyticsRepositoryImpl(getIt()),
      )
      ..registerLazySingleton<BudgetsRepository>(
        () => BudgetsRepositoryImpl(getIt()),
      )
      ..registerLazySingleton<TransactionsRepository>(
        () => TransactionsRepositoryImpl(getIt()),
      )
      ..registerFactory<DayEntriesCubit>(() => DayEntriesCubit(getIt()))
      ..registerFactory<DashboardCubit>(() => DashboardCubit(getIt(), getIt()))
      ..registerFactory<MonthOverviewCubit>(
        () => MonthOverviewCubit(getIt(), getIt()),
      );
  });

  tearDown(() async {
    await getIt<AppDatabase>().close();
    await getIt.reset();
  });

  Future<void> pumpDashboard(WidgetTester tester, AppSkin skin) async {
    await tester.binding.setSurfaceSize(const Size(390, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final GoRouter router = GoRouter(
      initialLocation: '/dashboard',
      routes: <RouteBase>[
        GoRoute(
          path: '/dashboard',
          builder: (BuildContext context, GoRouterState state) =>
              const DashboardScreen(),
        ),
        GoRoute(
          path: '/transactions/new',
          builder: (BuildContext context, GoRouterState state) =>
              const Text('новая операция'),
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

  /// Снять дерево, чтобы стримы drift закрылись до закрытия БД.
  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  }

  final Map<AppSkin, Type> blocks = <AppSkin, Type>{
    AppSkin.tun: TunPaceBlock,
    AppSkin.dala: DalaMonthBlock,
    AppSkin.pop: PopTodayBlock,
    AppSkin.tauelsizdik: TauelsizdikBlock,
    AppSkin.janaJyl: JanaJylBlock,
    AppSkin.qara: QaraBlock,
  };

  for (final MapEntry<AppSkin, Type> e in blocks.entries) {
    testWidgets('${e.key.name}: свой фирменный блок, баланс и общий дашборд', (
      WidgetTester tester,
    ) async {
      await pumpDashboard(tester, e.key);

      for (final Type t in blocks.values) {
        expect(find.byType(t), t == e.value ? findsOneWidget : findsNothing);
      }
      expect(find.text('Общий баланс'), findsOneWidget);
      expect(find.text('Расходы по категориям'), findsOneWidget);
      expect(find.text('Месяц'), findsOneWidget);
      await unmount(tester);
    });
  }

  testWidgets('сцена главной: снег у «Жаңа жыл», искры у «Тәуелсіздік»', (
    WidgetTester tester,
  ) async {
    for (final (AppSkin skin, SceneKind kind) in <(AppSkin, SceneKind)>[
      (AppSkin.janaJyl, SceneKind.snow),
      (AppSkin.tauelsizdik, SceneKind.sparks),
      (AppSkin.tun, SceneKind.none),
    ]) {
      await pumpDashboard(tester, skin);
      expect(tester.widget<SceneLayer>(find.byType(SceneLayer)).kind, kind);
      await unmount(tester);
    }
  });

  testWidgets('классика: без фирменного блока и без «+»', (
    WidgetTester tester,
  ) async {
    await pumpDashboard(tester, AppSkin.classic);

    for (final Type t in blocks.values) {
      expect(find.byType(t), findsNothing);
    }
    expect(find.text('Общий баланс'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsNothing);
    await unmount(tester);
  });

  testWidgets(
    'своей «+» на главной нет ни в одном стиле — она в нижней панели',
    (WidgetTester tester) async {
      for (final AppSkin skin in AppSkin.values) {
        await pumpDashboard(tester, skin);
        expect(find.byType(FloatingActionButton), findsNothing);
        await unmount(tester);
      }
    },
  );

  testWidgets('Дала: тап по дню календаря — шторка с записями дня', (
    WidgetTester tester,
  ) async {
    final AppDatabase db = getIt<AppDatabase>();
    final int gold = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card),
        );
    final DateTime now = DateTime.now();
    await getIt<TransactionsRepository>().createTransaction(
      accountId: gold,
      amountMinor: 189000,
      type: EntryType.expense,
      date: DateTime(now.year, now.month, now.day, 0, 5),
      note: 'такси до работы',
    );
    await pumpDashboard(tester, AppSkin.dala);

    await tester.tap(find.byKey(SpendCalendar.dayKey(now.day)));
    for (int i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.pumpAndSettle();
    expect(find.textContaining('Записи за'), findsOneWidget);
    expect(find.text('такси до работы'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets(
    '«Свободно до зарплаты» — в каждом стиле; в «Дала» вместо «Осталось в месяце»',
    (WidgetTester tester) async {
      for (final AppSkin skin in AppSkin.values) {
        await pumpDashboard(tester, skin);
        expect(find.byType(FreeUntilPaydayCard), findsOneWidget);
        expect(find.textContaining('Свободно до зарплаты'), findsOneWidget);
        expect(find.textContaining('Осталось в месяце'), findsNothing);
        expect(find.text('БЛИЖАЙШИЕ ПЛАТЕЖИ'), findsOneWidget);
        await unmount(tester);
      }
    },
  );
}
