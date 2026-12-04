import 'package:injectable/injectable.dart';

import '../domain/reminder_scheduler.dart';
import 'local_reminder_scheduler.dart';

/// Планировщик напоминаний для DI: интерфейс — тот же синглтон, что и
/// [LocalReminderScheduler] (его `initialize` вызывает `main`).
@module
abstract class PaymentsModule {
  @lazySingleton
  ReminderScheduler reminderScheduler(LocalReminderScheduler scheduler) =>
      scheduler;
}
