import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;

import '../domain/reminder_scheduler.dart';

/// Напоминания о платежах локальными пушами телефона
/// (`flutter_local_notifications`). Расписание неточное (Android — без
/// точных будильников), время — момент в UTC: базу часовых поясов грузить
/// не нужно, а пуш приходит в 10:00 по часам телефона на момент
/// планирования (приложение перепланирует при каждом запуске).
@lazySingleton
class LocalReminderScheduler implements ReminderScheduler {
  LocalReminderScheduler(this._prefs);

  final SharedPreferences _prefs;
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  Future<void>? _ready;
  VoidCallback? _onOpen;

  /// Спрашивали ли уже системное разрешение.
  static const String askedKey = 'payments.notificationsAsked';

  /// Метка наших пушей: тап по ним открывает список платежей.
  static const String payload = 'payments';

  static const NotificationDetails _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'payments',
      'Төлемдер · Платежи',
      channelDescription: 'Aqsha',
      icon: 'ic_stat_reminder',
      importance: Importance.high,
      priority: Priority.high,
    ),
    iOS: DarwinNotificationDetails(),
  );

  /// Готовит плагин; [onOpen] — тап по напоминанию в работающем
  /// приложении. `true` — приложение открыли тапом по напоминанию.
  Future<bool> initialize({required VoidCallback onOpen}) async {
    _onOpen = onOpen;
    await _ensureReady();
    try {
      final NotificationAppLaunchDetails? launch = await _plugin
          .getNotificationAppLaunchDetails();
      return (launch?.didNotificationLaunchApp ?? false) &&
          launch?.notificationResponse?.payload == payload;
    } on MissingPluginException {
      return false;
    }
  }

  Future<void> _ensureReady() => _ready ??= _init();

  Future<void> _init() async {
    // Разрешение — только после пояснения в форме платежа.
    const DarwinInitializationSettings darwin = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    try {
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('ic_stat_reminder'),
          iOS: darwin,
          macOS: darwin,
        ),
        onDidReceiveNotificationResponse: (NotificationResponse r) {
          if (r.payload == payload) _onOpen?.call();
        },
      );
    } on MissingPluginException {
      // Тесты и платформы без плагина: напоминаний просто нет.
    }
  }

  @override
  Future<void> replaceAll(List<ReminderNotification> reminders) async {
    await _ensureReady();
    try {
      await _plugin.cancelAllPendingNotifications();
      for (final ReminderNotification r in reminders) {
        await _plugin.zonedSchedule(
          id: r.id,
          title: r.title,
          body: r.body,
          payload: payload,
          scheduledDate: tz.TZDateTime.from(r.fireAt, tz.UTC),
          notificationDetails: _details,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        );
      }
    } on MissingPluginException {
      return;
    } on PlatformException catch (e) {
      debugPrint('Напоминания не запланированы: ${e.message}');
    }
  }

  @override
  Future<ReminderPermission> permission() async {
    await _ensureReady();
    final bool asked = _prefs.getBool(askedKey) ?? false;
    try {
      final bool enabled = await _enabled();
      if (enabled) return ReminderPermission.granted;
    } on MissingPluginException {
      return ReminderPermission.denied;
    }
    return asked ? ReminderPermission.denied : ReminderPermission.notAsked;
  }

  Future<bool> _enabled() async {
    final AndroidFlutterLocalNotificationsPlugin? android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android != null) {
      return await android.areNotificationsEnabled() ?? false;
    }
    final IOSFlutterLocalNotificationsPlugin? ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    final NotificationsEnabledOptions? options = await ios?.checkPermissions();
    return options?.isEnabled ?? false;
  }

  @override
  Future<bool> requestPermission() async {
    await _ensureReady();
    await _prefs.setBool(askedKey, true);
    try {
      final AndroidFlutterLocalNotificationsPlugin? android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      if (android != null) {
        return await android.requestNotificationsPermission() ?? false;
      }
      final IOSFlutterLocalNotificationsPlugin? ios = _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();
      return await ios?.requestPermissions(alert: true, sound: true) ?? false;
    } on MissingPluginException {
      return false;
    }
  }
}
