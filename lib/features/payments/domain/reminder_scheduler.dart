import 'package:freezed_annotation/freezed_annotation.dart';

part 'reminder_scheduler.freezed.dart';

/// Локальное уведомление о платеже: текст и время (по телефону).
@freezed
abstract class ReminderNotification with _$ReminderNotification {
  const factory ReminderNotification({
    required int id,
    required DateTime fireAt,
    required String title,
    required String body,
  }) = _ReminderNotification;
}

/// Можно ли слать уведомления: разрешено, ещё не спрашивали или отказали.
enum ReminderPermission { granted, notAsked, denied }

/// Планировщик локальных уведомлений (в приложении — пуши телефона, в
/// тестах — фейк).
abstract interface class ReminderScheduler {
  /// Заменяет все запланированные напоминания на [reminders].
  Future<void> replaceAll(List<ReminderNotification> reminders);

  Future<ReminderPermission> permission();

  /// Системный запрос разрешения; `true` — разрешили.
  Future<bool> requestPermission();
}
