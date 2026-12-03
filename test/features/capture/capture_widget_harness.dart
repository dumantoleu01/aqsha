import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/capture/data/capture_settings_repository_impl.dart';
import 'package:aqsha/features/capture/data/notification_capture_service.dart';
import 'package:aqsha/features/capture/presentation/cubit/capture_settings_cubit.dart';
import 'package:aqsha/features/capture/presentation/cubit/capture_sources_cubit.dart';
import 'package:aqsha/features/capture/presentation/cubit/new_payments_cubit.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/merchant_rules/presentation/cubit/merchant_rules_cubit.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'capture_test_env.dart';

/// Регистрирует в getIt всё, что нужно экранам автозаписи, на in-memory БД.
Future<CaptureSettingsRepositoryImpl> registerCaptureScreens(
  CaptureTestEnv env,
) async {
  SharedPreferences.setMockInitialValues(<String, Object>{});
  final CaptureSettingsRepositoryImpl settings = CaptureSettingsRepositoryImpl(
    await SharedPreferences.getInstance(),
  );
  await getIt.reset();
  final TransactionsRepositoryImpl transactions = TransactionsRepositoryImpl(
    env.db,
  );
  final CategoriesRepositoryImpl categories = CategoriesRepositoryImpl(env.db);
  getIt
    ..registerSingleton<NotificationCaptureService>(
      NotificationCaptureService(env.save),
    )
    ..registerFactory<NewPaymentsCubit>(
      () => NewPaymentsCubit(transactions, categories, env.rules),
    )
    ..registerFactory<CaptureSettingsCubit>(
      () => CaptureSettingsCubit(settings),
    )
    ..registerFactory<CaptureSourcesCubit>(
      () => CaptureSourcesCubit(AccountsRepositoryImpl(env.db), env.sources),
    )
    ..registerFactory<MerchantRulesCubit>(
      () => MerchantRulesCubit(env.rules, categories),
    );
  return settings;
}

/// Экран в MaterialApp на русском; [reduceMotion] — «Уменьшить движение».
/// С [router] экран открывается через go_router (нужно для `context.pop`).
Widget captureApp(
  Widget? home, {
  GoRouter? router,
  bool reduceMotion = true,
  ThemeData? theme,
}) {
  Widget builder(BuildContext context, Widget? child) => MediaQuery(
    data: MediaQuery.of(context).copyWith(disableAnimations: reduceMotion),
    child: child!,
  );
  if (router != null) {
    return MaterialApp.router(
      theme: theme ?? AppTheme.light,
      locale: const Locale('ru'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      builder: builder,
      routerConfig: router,
    );
  }
  return MaterialApp(
    theme: theme ?? AppTheme.light,
    locale: const Locale('ru'),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    builder: builder,
    home: home,
  );
}

/// Убирает экран и закрывает БД внутри FakeAsync: потоки drift открыты в
/// фейковой зоне, и `close()` из `tearDown` ждал бы их вечно.
Future<void> disposeScreen(WidgetTester tester, CaptureTestEnv env) async {
  await tester.pumpWidget(const SizedBox());
  final Future<void> closing = env.dispose();
  for (int i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  await closing;
}

/// Запросы drift не планируют кадров, поэтому `pumpAndSettle` может выйти
/// раньше, чем они завершатся. Прокачиваем фейковое время явно.
Future<void> pumpFor(WidgetTester tester, {int steps = 10}) async {
  for (int i = 0; i < steps; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}
