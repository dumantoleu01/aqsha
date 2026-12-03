import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:notification_listener_service/notification_event.dart';
import 'package:notification_listener_service/notification_listener_service.dart';

import '../domain/captured_payment.dart';
import '../domain/save_captured_payment.dart';

/// Ловит пуш-уведомления банков (Android) и создаёт черновики операций
/// через общий [SaveCapturedPayment]. На не-Android платформах — no-op.
@lazySingleton
class NotificationCaptureService {
  NotificationCaptureService(this._save);

  final SaveCapturedPayment _save;

  StreamSubscription<ServiceNotificationEvent>? _sub;

  /// Пуши обрабатываются строго по очереди — иначе проверка дублей гоняется.
  Future<void> _queue = Future<void>.value();

  bool get isSupported => !kIsWeb && Platform.isAndroid;

  Future<bool> isEnabled() async =>
      isSupported && await NotificationListenerService.isPermissionGranted();

  Future<bool> requestPermission() async =>
      isSupported && await NotificationListenerService.requestPermission();

  void start() {
    if (!isSupported || _sub != null) return;
    _sub = NotificationListenerService.notificationsStream.listen(_onEvent);
  }

  void stop() {
    _sub?.cancel();
    _sub = null;
  }

  /// Пуш Android → оплата в формате автозаписи (`app` = packageName).
  ///
  /// `id` стабилен для одинакового текста в пределах дня: повторно
  /// показанный пуш распознаётся как дубль.
  static CapturedPayment toPayment(ServiceNotificationEvent e) {
    final DateTime at = e.humanTime;
    final String day = '${at.year}-${at.month}-${at.day}';
    return CapturedPayment(
      id: 'android:${e.packageName}:$day:${e.title}|${e.content}',
      kind: CaptureKind.notification,
      createdAt: at,
      app: e.packageName,
      title: e.title,
      body: e.content,
    );
  }

  void _onEvent(ServiceNotificationEvent e) {
    if (e.hasRemoved) return;
    _queue = _queue.then((_) => _process(e));
  }

  /// Ошибка одного пуша не должна останавливать очередь.
  Future<void> _process(ServiceNotificationEvent e) async {
    try {
      // Android: правило даёт только подсказку, запись остаётся черновиком.
      await _save(toPayment(e), confirmByRule: false);
    } on Exception catch (error) {
      debugPrint('NotificationCapture: skip push: $error');
    }
  }
}
