/// Чем телефон откроет приложение — для подписи кнопки на экране
/// блокировки: Face ID, Touch ID или нейтрально (Android, только код).
enum DeviceUnlockKind { faceId, touchId, other }

/// Чем закончилась проверка владельца.
enum DeviceAuthResult {
  success,

  /// Отменили сами или система (звонок, уход в фон) — можно повторить.
  cancelled,

  /// На телефоне нет ни биометрии, ни кода.
  unavailable,

  /// Не узнали, заблокировано после попыток или иная ошибка.
  failed,
}

/// Проверка владельца средствами телефона: Face ID / Touch ID / отпечаток
/// или код телефона. Своего PIN у Aqsha нет. В приложении — `local_auth`,
/// в тестах — фейк.
abstract interface class DeviceAuthenticator {
  /// Есть ли на телефоне биометрия или код.
  Future<bool> isAvailable();

  Future<DeviceUnlockKind> unlockKind();

  /// Системная проверка с пояснением [reason].
  Future<DeviceAuthResult> authenticate(String reason);
}
