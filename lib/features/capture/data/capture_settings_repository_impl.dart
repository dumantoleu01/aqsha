import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/capture_settings.dart';
import '../domain/capture_settings_repository.dart';

@LazySingleton(as: CaptureSettingsRepository)
class CaptureSettingsRepositoryImpl implements CaptureSettingsRepository {
  CaptureSettingsRepositoryImpl(this._prefs);

  final SharedPreferences _prefs;
  final StreamController<CaptureSettings> _changes =
      StreamController<CaptureSettings>.broadcast();

  static const String popupModeKey = 'capture.popupMode';
  static const String showRecordedToastKey = 'capture.showRecordedToast';

  @override
  CaptureSettings get current => CaptureSettings(
    popupMode: _popupMode(_prefs.getString(popupModeKey)),
    showRecordedToast: _prefs.getBool(showRecordedToastKey) ?? true,
  );

  @override
  Stream<CaptureSettings> watch() => _changes.stream;

  @override
  Future<void> setPopupMode(CapturePopupMode mode) async {
    await _prefs.setString(popupModeKey, mode.name);
    _changes.add(current);
  }

  @override
  Future<void> setShowRecordedToast(bool value) async {
    await _prefs.setBool(showRecordedToastKey, value);
    _changes.add(current);
  }

  static CapturePopupMode _popupMode(String? name) {
    for (final CapturePopupMode mode in CapturePopupMode.values) {
      if (mode.name == name) return mode;
    }
    return CapturePopupMode.snippet;
  }
}
