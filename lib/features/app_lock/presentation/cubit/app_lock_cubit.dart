import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/app_lock_settings_repository.dart';
import '../../domain/device_authenticator.dart';
import 'app_lock_state.dart';

/// Блокировка приложения Face ID / Touch ID / кодом телефона.
///
/// Закрывает при холодном запуске и при возврате, если приложение было в
/// фоне [relockAfter] и дольше. Пока блокировка включена, в фоне и в
/// неактивном состоянии содержимое закрыто заглушкой (суммы не видны в
/// переключателе приложений). Пока идёт проверка, уход в фон не считается:
/// код телефона на Android вводится в отдельном окне.
@lazySingleton
class AppLockCubit extends Cubit<AppLockState> {
  AppLockCubit(
    this._auth,
    this._settings, {
    @ignoreParam DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now,
       super(
         AppLockState(enabled: _settings.enabled, locked: _settings.enabled),
       ) {
    _loadKind();
  }

  final DeviceAuthenticator _auth;
  final AppLockSettingsRepository _settings;
  final DateTime Function() _clock;

  /// Через сколько в фоне блокировать снова.
  static const Duration relockAfter = Duration(seconds: 60);

  /// Когда ушли в фон (`hidden` / `paused`); `null` — не уходили.
  DateTime? _backgroundSince;

  Future<void> _loadKind() async {
    final DeviceUnlockKind kind = await _auth.unlockKind();
    if (!isClosed) emit(state.copyWith(kind: kind));
  }

  /// Системная проверка; удалась — открываем.
  Future<void> unlock(String reason) async {
    if (!state.locked || state.authenticating) return;
    emit(state.copyWith(authenticating: true));
    final DeviceAuthResult result = await _auth.authenticate(reason);
    _backgroundSince = null;
    if (isClosed) return;
    emit(
      state.copyWith(
        authenticating: false,
        locked: result != DeviceAuthResult.success,
      ),
    );
  }

  /// Смена жизненного цикла приложения.
  void lifecycleChanged(AppLifecycleState lifecycle) {
    switch (lifecycle) {
      case AppLifecycleState.resumed:
        _resumed();
      case AppLifecycleState.inactive:
        emit(state.copyWith(obscured: state.enabled));
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
        if (!state.authenticating) _backgroundSince ??= _clock();
        emit(state.copyWith(obscured: state.enabled));
      case AppLifecycleState.detached:
        return;
    }
  }

  void _resumed() {
    final DateTime? since = _backgroundSince;
    _backgroundSince = null;
    if (since == null) {
      emit(state.copyWith(obscured: false));
      return;
    }
    final bool relock =
        state.enabled && _clock().difference(since) >= relockAfter;
    final bool locked = state.locked || relock;
    emit(
      state.copyWith(
        obscured: false,
        locked: locked,
        prompt: locked ? state.prompt + 1 : state.prompt,
      ),
    );
  }

  /// Включить — только после успешной проверки; на телефоне без биометрии
  /// и кода — сообщение [AppLockNotice.unavailable].
  Future<void> setEnabled(bool enabled, {required String reason}) async {
    if (!enabled) {
      await _settings.setEnabled(false);
      emit(state.copyWith(enabled: false, locked: false));
      return;
    }
    if (!await _auth.isAvailable()) {
      emit(state.copyWith(notice: AppLockNotice.unavailable));
      return;
    }
    emit(state.copyWith(authenticating: true));
    final DeviceAuthResult result = await _auth.authenticate(reason);
    _backgroundSince = null;
    if (result == DeviceAuthResult.success) {
      await _settings.setEnabled(true);
    }
    emit(
      state.copyWith(
        authenticating: false,
        enabled: result == DeviceAuthResult.success,
        notice: switch (result) {
          DeviceAuthResult.success || DeviceAuthResult.cancelled => null,
          DeviceAuthResult.unavailable => AppLockNotice.unavailable,
          DeviceAuthResult.failed => AppLockNotice.failed,
        },
      ),
    );
  }

  /// Сообщение показано.
  void noticeShown() => emit(state.copyWith(notice: null));
}
