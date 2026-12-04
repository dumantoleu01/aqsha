import 'dart:async';

import 'package:aqsha/features/app_lock/domain/device_authenticator.dart';

/// Проверка без телефона: ответ задаёт тест, вызовы считаются.
class FakeDeviceAuthenticator implements DeviceAuthenticator {
  FakeDeviceAuthenticator({
    this.available = true,
    this.kind = DeviceUnlockKind.faceId,
    this.result = DeviceAuthResult.success,
  });

  bool available;
  DeviceUnlockKind kind;
  DeviceAuthResult result;

  /// Сколько раз показывали системную проверку и с какой причиной.
  final List<String> reasons = <String>[];

  /// Если задан — проверка ждёт его (чтобы поймать «идёт проверка»).
  Completer<DeviceAuthResult>? pending;

  @override
  Future<bool> isAvailable() async => available;

  @override
  Future<DeviceUnlockKind> unlockKind() async => kind;

  @override
  Future<DeviceAuthResult> authenticate(String reason) async {
    reasons.add(reason);
    final Completer<DeviceAuthResult>? wait = pending;
    if (wait != null) return wait.future;
    return result;
  }
}
