import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/di/injection.dart';
import 'core/licenses/asset_licenses.dart';
import 'core/locale/app_language_listener.dart';
import 'core/locale/locale_cubit.dart';
import 'core/router/app_router.dart';
import 'core/router/app_routes.dart';
import 'core/theme/app_skin.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/skin_cubit.dart';
import 'core/theme/theme_cubit.dart';
import 'features/app_lock/presentation/app_lock_gate.dart';
import 'features/app_lock/presentation/cubit/app_lock_cubit.dart';
import 'features/capture/data/ios_capture_sync.dart';
import 'features/capture/data/notification_capture_service.dart';
import 'features/home_widget/data/home_widget_sync.dart';
import 'features/onboarding/presentation/onboarding_screen.dart';
import 'features/payments/data/local_reminder_scheduler.dart';
import 'features/payments/data/payment_reminders_sync.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  registerAssetLicenses();
  await configureDependencies();
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  if (!getIt.isRegistered<SharedPreferences>()) {
    getIt.registerSingleton<SharedPreferences>(prefs);
  }
  onboardingCompleted = prefs.getBool(onboardedPrefKey) ?? false;

  // Android: если доступ к уведомлениям уже выдан — запускаем автозахват.
  final NotificationCaptureService capture =
      getIt<NotificationCaptureService>();
  if (await capture.isEnabled()) {
    capture.start();
  }

  // iOS: «входящие» автозаписи и снимок для Swift (на других — no-op).
  final IosCaptureSync iosCapture = getIt<IosCaptureSync>()..start();
  // Виджеты на рабочем столе (Android): цифры дня и месяца в цветах стиля.
  final HomeWidgetSync homeWidget = getIt<HomeWidgetSync>()..start();
  // Окошко после оплаты и виджеты рисуются в теме Aqsha, а не только в
  // теме телефона.
  final ThemeCubit themeCubit = ThemeCubit(prefs);
  iosCapture.updateTheme(themeCubit.state.name);
  homeWidget.updateTheme(themeCubit.state.name);
  themeCubit.stream.listen((ThemeMode mode) {
    iosCapture.updateTheme(mode.name);
    homeWidget.updateTheme(mode.name);
  });
  // …и в цветах выбранного стиля.
  final SkinCubit skinCubit = SkinCubit(prefs);
  iosCapture.updateSkin(skinCubit.state);
  homeWidget.updateSkin(skinCubit.state);
  skinCubit.stream.listen((AppSkin skin) {
    iosCapture.updateSkin(skin);
    homeWidget.updateSkin(skin);
  });

  // Напоминания об обязательных платежах: тап по пушу — список платежей;
  // расписание пересобирается при запуске и при каждом изменении.
  final bool openedFromReminder = await getIt<LocalReminderScheduler>()
      .initialize(onOpen: _openPayments);
  final PaymentRemindersSync reminders = getIt<PaymentRemindersSync>()..start();

  runApp(
    AqshaApp(
      localeCubit: LocaleCubit(prefs),
      themeCubit: themeCubit,
      skinCubit: skinCubit,
      appLockCubit: getIt<AppLockCubit>(),
      onLanguageResolved: (String language) {
        iosCapture.updateLanguage(language);
        reminders.setLanguage(language);
        homeWidget.updateLanguage(language);
      },
    ),
  );
  if (openedFromReminder) {
    WidgetsBinding.instance.addPostFrameCallback((_) => _openPayments());
  }
}

/// Тап по напоминанию о платеже.
void _openPayments() => appRouter.push(AppRoutes.payments);

class AqshaApp extends StatelessWidget {
  const AqshaApp({
    super.key,
    required this.localeCubit,
    required this.themeCubit,
    required this.skinCubit,
    required this.appLockCubit,
    this.onLanguageResolved,
  });

  final LocaleCubit localeCubit;
  final ThemeCubit themeCubit;

  /// Стиль приложения; светлую или тёмную тему стиля выбирает [themeCubit].
  final SkinCubit skinCubit;

  /// Блокировка Face ID / кодом телефона — поверх всего приложения.
  final AppLockCubit appLockCubit;

  /// Действующий язык интерфейса (нужен снимку автозаписи iOS).
  final ValueChanged<String>? onLanguageResolved;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: <BlocProvider<dynamic>>[
        BlocProvider<LocaleCubit>.value(value: localeCubit),
        BlocProvider<ThemeCubit>.value(value: themeCubit),
        BlocProvider<SkinCubit>.value(value: skinCubit),
        BlocProvider<AppLockCubit>.value(value: appLockCubit),
      ],
      child: Builder(
        builder: (BuildContext context) {
          final Locale? locale = context.watch<LocaleCubit>().state;
          final ThemeMode mode = context.watch<ThemeCubit>().state;
          final AppSkin skin = context.watch<SkinCubit>().state;
          return MaterialApp.router(
            title: 'Aqsha',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.of(skin, Brightness.light),
            darkTheme: AppTheme.of(skin, Brightness.dark),
            themeMode: mode,
            locale: locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            routerConfig: appRouter,
            builder: _withOverlays,
          );
        },
      ),
    );
  }

  /// Над роутером: блокировка и слушатель языка.
  Widget _withOverlays(BuildContext context, Widget? child) {
    final Widget app = AppLockGate(child: child ?? const SizedBox.shrink());
    final ValueChanged<String>? onChanged = onLanguageResolved;
    if (onChanged == null) return app;
    return AppLanguageListener(onChanged: onChanged, child: app);
  }
}
