/// Включена ли блокировка приложения (по умолчанию — нет).
abstract interface class AppLockSettingsRepository {
  bool get enabled;

  Future<void> setEnabled(bool enabled);
}
