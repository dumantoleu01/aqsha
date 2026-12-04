import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/accounts/domain/accounts_repository.dart';
import 'package:aqsha/features/budgets/data/budgets_repository_impl.dart';
import 'package:aqsha/features/budgets/domain/budgets_repository.dart';
import 'package:aqsha/features/dashboard/data/analytics_repository_impl.dart';
import 'package:aqsha/features/dashboard/domain/analytics_repository.dart';
import 'package:aqsha/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:aqsha/features/dashboard/presentation/cubit/month_overview_cubit.dart';
import 'package:aqsha/features/dashboard/presentation/dashboard_screen.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/dala_month_block.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/pop_today_block.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/tun_pace_block.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  setUp(() async {
    await getIt.reset();
    getIt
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

  testWidgets('только у Pop «+» на дашборде — открывает новую операцию', (
    WidgetTester tester,
  ) async {
    await pumpDashboard(tester, AppSkin.tun);
    expect(find.byType(FloatingActionButton), findsNothing);
    await unmount(tester);

    await pumpDashboard(tester, AppSkin.pop);
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    expect(find.text('новая операция'), findsOneWidget);
    await unmount(tester);
  });
}
