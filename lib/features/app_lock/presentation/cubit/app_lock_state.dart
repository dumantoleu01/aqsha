import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/device_authenticator.dart';

part 'app_lock_state.freezed.dart';

/// Сообщение для «Настроек» после попытки включить блокировку.
enum AppLockNotice {
  /// На телефоне нет ни биометрии, ни кода.
  unavailable,

  /// Проверка не прошла.
  failed,
}

@freezed
abstract class AppLockState with _$AppLockState {
  const factory AppLockState({
    /// Блокировка включена в настройках.
    required bool enabled,

    /// Показан экран блокировки.
    required bool locked,

    /// Приложение в фоне или неактивно — содержимое под заглушкой.
    @Default(false) bool obscured,

    /// Идёт системная проверка.
    @Default(false) bool authenticating,
    @Default(DeviceUnlockKind.other) DeviceUnlockKind kind,

    /// Растёт, когда экран блокировки должен сам попросить проверку
    /// (вернулись из фона и снова закрыто).
    @Default(0) int prompt,
    AppLockNotice? notice,
  }) = _AppLockState;
}
