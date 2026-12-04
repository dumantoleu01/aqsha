import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/app_lock_settings_repository.dart';

@LazySingleton(as: AppLockSettingsRepository)
class AppLockSettingsRepositoryImpl implements AppLockSettingsRepository {
  AppLockSettingsRepositoryImpl(this._prefs);

  final SharedPreferences _prefs;

  static const String key = 'security.appLock';

  @override
  bool get enabled => _prefs.getBool(key) ?? false;

  @override
  Future<void> setEnabled(bool enabled) => _prefs.setBool(key, enabled);
}
