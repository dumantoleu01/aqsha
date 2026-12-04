import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/payday_settings_repository.dart';

@LazySingleton(as: PaydaySettingsRepository)
class PaydaySettingsRepositoryImpl implements PaydaySettingsRepository {
  PaydaySettingsRepositoryImpl(this._prefs);

  final SharedPreferences _prefs;
  final StreamController<int?> _changes = StreamController<int?>.broadcast();

  static const String key = 'payments.payday';

  @override
  int? get manualDay => _prefs.getInt(key);

  @override
  Stream<int?> watch() => Stream<int?>.multi((MultiStreamController<int?> c) {
    c.add(manualDay);
    final StreamSubscription<int?> sub = _changes.stream.listen(c.add);
    c.onCancel = sub.cancel;
  });

  @override
  Future<void> setManualDay(int? day) async {
    if (day == null) {
      await _prefs.remove(key);
    } else {
      await _prefs.setInt(key, day);
    }
    _changes.add(day);
  }
}
