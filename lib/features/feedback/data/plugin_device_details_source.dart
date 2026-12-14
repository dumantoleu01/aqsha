import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../domain/device_details.dart';
import 'android_model_name.dart';

/// Модель, система и версия Aqsha — из плагинов `device_info_plus` и
/// `package_info_plus`. Плагин не ответил — отзыв всё равно уходит.
@LazySingleton(as: DeviceDetailsSource)
class PluginDeviceDetailsSource implements DeviceDetailsSource {
  final DeviceInfoPlugin _info = DeviceInfoPlugin();

  @override
  Future<DeviceDetails> read() async {
    try {
      final PackageInfo app = await PackageInfo.fromPlatform();
      return await _describe('${app.version} (${app.buildNumber})');
    } on PlatformException {
      return DeviceDetails(
        model: '?',
        system: Platform.operatingSystem,
        appVersion: '?',
      );
    }
  }

  Future<DeviceDetails> _describe(String appVersion) async {
    if (Platform.isIOS) {
      final IosDeviceInfo ios = await _info.iosInfo;
      return DeviceDetails(
        model: ios.modelName,
        system: '${ios.systemName} ${ios.systemVersion}',
        appVersion: appVersion,
      );
    }
    if (Platform.isAndroid) {
      final AndroidDeviceInfo android = await _info.androidInfo;
      return DeviceDetails(
        model: androidModelName(android.manufacturer, android.model),
        system:
            'Android ${android.version.release} (SDK ${android.version.sdkInt})',
        appVersion: appVersion,
      );
    }
    return DeviceDetails(
      model: Platform.operatingSystem,
      system: Platform.operatingSystemVersion,
      appVersion: appVersion,
    );
  }
}
