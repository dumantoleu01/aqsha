import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/features/app_lock/data/app_lock_settings_repository_impl.dart';
import 'package:aqsha/features/app_lock/domain/device_authenticator.dart';
import 'package:aqsha/features/app_lock/presentation/app_lock_gate.dart';
import 'package:aqsha/features/app_lock/presentation/cubit/app_lock_cubit.dart';
import 'package:aqsha/features/app_lock/presentation/widgets/lock_screen.dart';
import 'package:aqsha/features/app_lock/presentation/widgets/privacy_cover.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_device_authenticator.dart';

void main() {
  late FakeDeviceAuthenticator auth;
  late DateTime now;

  setUp(() {
    auth = FakeDeviceAuthenticator(result: DeviceAuthResult.cancelled);
    now = DateTime(2026, 12, 4, 10);
  });

  Future<AppLockCubit> pump(
    WidgetTester tester, {
    required bool enabled,
  }) async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      AppLockSettingsRepositoryImpl.key: enabled,
    });
    final AppLockCubit cubit = AppLockCubit(
      auth,
      AppLockSettingsRepositoryImpl(await SharedPreferences.getInstance()),
      clock: () => now,
    );
    addTearDown(cubit.close);
    await tester.pumpWidget(
      BlocProvider<AppLockCubit>.value(
        value: cubit,
        child: MaterialApp(
          theme: AppTheme.of(AppSkin.dala, Brightness.light),
          locale: const Locale('ru'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          builder: (BuildContext context, Widget? child) =>
              AppLockGate(child: child!),
          home: const Scaffold(body: Text('Баланс 141 940 ₸')),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return cubit;
  }

  testWidgets(
    'включена: экран блокировки сам просит проверку, кнопка — ещё раз',
    (WidgetTester tester) async {
      await pump(tester, enabled: true);
      expect(find.byType(LockScreen), findsOneWidget);
      expect(find.text('Данные под защитой'), findsOneWidget);
      expect(auth.reasons, <String>['Откройте Aqsha']);

      auth.result = DeviceAuthResult.success;
      await tester.tap(find.text('Открыть с Face ID'));
      await tester.pumpAndSettle();
      expect(auth.reasons, hasLength(2));
      expect(find.byType(LockScreen), findsNothing);
      expect(find.text('Баланс 141 940 ₸'), findsOneWidget);
    },
  );

  testWidgets('на Android подпись кнопки нейтральная', (
    WidgetTester tester,
  ) async {
    auth.kind = DeviceUnlockKind.other;
    await pump(tester, enabled: true);
    expect(find.text('Разблокировать'), findsOneWidget);
  });

  testWidgets('в фоне — заглушка, суммы не видны; выключена — заглушки нет', (
    WidgetTester tester,
  ) async {
    auth.result = DeviceAuthResult.success;
    final AppLockCubit cubit = await pump(tester, enabled: true);
    expect(find.byType(LockScreen), findsNothing);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pumpAndSettle();
    expect(find.byType(PrivacyCover), findsOneWidget);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.byType(PrivacyCover), findsNothing);

    await cubit.setEnabled(false, reason: 'r');
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pumpAndSettle();
    expect(find.byType(PrivacyCover), findsNothing);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
  });

  testWidgets('после минуты в фоне — снова закрыто и проверка сама', (
    WidgetTester tester,
  ) async {
    auth.result = DeviceAuthResult.success;
    await pump(tester, enabled: true);
    auth.result = DeviceAuthResult.cancelled;

    for (final AppLifecycleState s in <AppLifecycleState>[
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(s);
    }
    now = now.add(const Duration(minutes: 2));
    for (final AppLifecycleState s in <AppLifecycleState>[
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(s);
    }
    await tester.pumpAndSettle();
    expect(find.byType(LockScreen), findsOneWidget);
    expect(auth.reasons, hasLength(2));
  });

  testWidgets(
    'напоминание при блокировке: экран открывается под ней, виден после проверки',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        AppLockSettingsRepositoryImpl.key: true,
      });
      final AppLockCubit cubit = AppLockCubit(
        auth,
        AppLockSettingsRepositoryImpl(await SharedPreferences.getInstance()),
        clock: () => now,
      );
      addTearDown(cubit.close);
      final GoRouter router = GoRouter(
        initialLocation: '/home',
        routes: <RouteBase>[
          GoRoute(
            path: '/home',
            builder: (_, _) => const Scaffold(body: Text('Главная')),
          ),
          GoRoute(
            path: '/payments',
            builder: (_, _) => const Scaffold(body: Text('Платежи')),
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        BlocProvider<AppLockCubit>.value(
          value: cubit,
          child: MaterialApp.router(
            locale: const Locale('ru'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            routerConfig: router,
            builder: (BuildContext context, Widget? child) =>
                AppLockGate(child: child!),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(LockScreen), findsOneWidget);

      // Тап по напоминанию — как `_openPayments` в main.dart.
      router.push('/payments');
      await tester.pumpAndSettle();
      expect(find.byType(LockScreen), findsOneWidget);
      expect(find.text('Платежи').hitTestable(), findsNothing);

      auth.result = DeviceAuthResult.success;
      await tester.tap(find.text('Открыть с Face ID'));
      await tester.pumpAndSettle();
      expect(find.byType(LockScreen), findsNothing);
      expect(find.text('Платежи').hitTestable(), findsOneWidget);
    },
  );
}
