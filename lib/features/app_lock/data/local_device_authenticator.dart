import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:local_auth/local_auth.dart';

import '../domain/device_authenticator.dart';

/// Проверка через `local_auth`: биометрия или код телефона
/// (`biometricOnly: false`) — своего PIN нет.
@LazySingleton(as: DeviceAuthenticator)
class LocalDeviceAuthenticator implements DeviceAuthenticator {
  final LocalAuthentication _auth = LocalAuthentication();

  @override
  Future<bool> isAvailable() async {
    try {
      return await _auth.isDeviceSupported();
    } on LocalAuthException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  /// На iPhone — Face ID или Touch ID по тому, что настроено; на Android
  /// подпись нейтральная: там лицо, отпечаток или код — на выбор системы.
  @override
  Future<DeviceUnlockKind> unlockKind() async {
    if (defaultTargetPlatform != TargetPlatform.iOS) {
      return DeviceUnlockKind.other;
    }
    try {
      final List<BiometricType> types = await _auth.getAvailableBiometrics();
      if (types.contains(BiometricType.face)) return DeviceUnlockKind.faceId;
      if (types.contains(BiometricType.fingerprint)) {
        return DeviceUnlockKind.touchId;
      }
      return DeviceUnlockKind.other;
    } on LocalAuthException {
      return DeviceUnlockKind.other;
    } on MissingPluginException {
      return DeviceUnlockKind.other;
    }
  }

  @override
  Future<DeviceAuthResult> authenticate(String reason) async {
    try {
      final bool ok = await _auth.authenticate(localizedReason: reason);
      return ok ? DeviceAuthResult.success : DeviceAuthResult.cancelled;
    } on LocalAuthException catch (e) {
      return _resultOf(e.code);
    } on MissingPluginException {
      return DeviceAuthResult.unavailable;
    } on PlatformException catch (e) {
      debugPrint('local_auth: ${e.code} ${e.message}');
      return DeviceAuthResult.failed;
    }
  }

  static DeviceAuthResult _resultOf(
    LocalAuthExceptionCode code,
  ) => switch (code) {
    LocalAuthExceptionCode.userCanceled ||
    LocalAuthExceptionCode.systemCanceled ||
    LocalAuthExceptionCode.timeout ||
    LocalAuthExceptionCode.authInProgress ||
    LocalAuthExceptionCode.uiUnavailable ||
    LocalAuthExceptionCode.userRequestedFallback => DeviceAuthResult.cancelled,
    LocalAuthExceptionCode.noCredentialsSet ||
    LocalAuthExceptionCode.noBiometricHardware ||
    LocalAuthExceptionCode.noBiometricsEnrolled => DeviceAuthResult.unavailable,
    _ => DeviceAuthResult.failed,
  };
}
