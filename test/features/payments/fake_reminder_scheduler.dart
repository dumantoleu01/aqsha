import 'dart:async';

import 'package:aqsha/features/payments/domain/reminder_scheduler.dart';

/// Фейк планировщика: запоминает расписания и отвечает заданным
/// разрешением.
class FakeReminderScheduler implements ReminderScheduler {
  FakeReminderScheduler({this.current = ReminderPermission.granted});

  ReminderPermission current;

  /// Что ответит системный запрос.
  bool grantOnRequest = true;
  int requests = 0;

  final StreamController<List<ReminderNotification>> _plans =
      StreamController<List<ReminderNotification>>.broadcast();
  List<ReminderNotification> scheduled = <ReminderNotification>[];

  /// Каждый `replaceAll`.
  Stream<List<ReminderNotification>> get plans => _plans.stream;

  @override
  Future<void> replaceAll(List<ReminderNotification> reminders) async {
    scheduled = reminders;
    _plans.add(reminders);
  }

  @override
  Future<ReminderPermission> permission() async => current;

  @override
  Future<bool> requestPermission() async {
    requests++;
    current = grantOnRequest
        ? ReminderPermission.granted
        : ReminderPermission.denied;
    return grantOnRequest;
  }
}
