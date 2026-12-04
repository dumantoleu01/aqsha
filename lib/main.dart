import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/di/injection.dart';
import 'core/locale/app_language_listener.dart';
import 'core/locale/locale_cubit.dart';
import 'core/router/app_router.dart';
import 'core/router/app_routes.dart';
import 'core/theme/app_skin.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/skin_cubit.dart';
import 'core/theme/theme_cubit.dart';
import 'features/capture/data/ios_capture_sync.dart';
import 'features/capture/data/notification_capture_service.dart';
import 'features/onboarding/presentation/onboarding_screen.dart';
import 'features/payments/data/local_reminder_scheduler.dart';
import 'features/payments/data/payment_reminders_sync.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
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
  // Окошко после оплаты рисуется в теме Aqsha, а не только в теме iPhone.
  final ThemeCubit themeCubit = ThemeCubit(prefs);
  iosCapture.updateTheme(themeCubit.state.name);
  themeCubit.stream.listen(
    (ThemeMode mode) => iosCapture.updateTheme(mode.name),
  );
  // …и в цветах выбранного стиля.
  final SkinCubit skinCubit = SkinCubit(prefs);
  iosCapture.updateSkin(skinCubit.state);
  skinCubit.stream.listen(iosCapture.updateSkin);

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
      onLanguageResolved: (String language) {
        iosCapture.updateLanguage(language);
        reminders.setLanguage(language);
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
    this.onLanguageResolved,
  });

  final LocaleCubit localeCubit;
  final ThemeCubit themeCubit;

  /// Стиль приложения; светлую или тёмную тему стиля выбирает [themeCubit].
  final SkinCubit skinCubit;

  /// Действующий язык интерфейса (нужен снимку автозаписи iOS).
  final ValueChanged<String>? onLanguageResolved;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: <BlocProvider<dynamic>>[
        BlocProvider<LocaleCubit>.value(value: localeCubit),
        BlocProvider<ThemeCubit>.value(value: themeCubit),
        BlocProvider<SkinCubit>.value(value: skinCubit),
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
            builder: _withLanguageListener,
          );
        },
      ),
    );
  }

  Widget _withLanguageListener(BuildContext context, Widget? child) {
    final Widget app = child ?? const SizedBox.shrink();
    final ValueChanged<String>? onChanged = onLanguageResolved;
    if (onChanged == null) return app;
    return AppLanguageListener(onChanged: onChanged, child: app);
  }
}
