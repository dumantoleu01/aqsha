import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/theme/app_skin.dart';
import '../domain/festive_memory.dart';

/// [FestiveMemory] в `shared_preferences`. Стиль хранится по имени, как и
/// сам выбранный стиль (`app_skin`).
class FestiveMemoryPrefs implements FestiveMemory {
  FestiveMemoryPrefs(this._prefs);

  final SharedPreferences _prefs;

  static const String _applied = 'festive_applied';
  static const String _before = 'festive_skin_before';
  static const String _dismissed = 'festive_dismissed';

  @override
  String? get appliedSeason => _prefs.getString(_applied);

  @override
  AppSkin? get skinBefore {
    final String? name = _prefs.getString(_before);
    return name == null ? null : AppSkin.fromName(name);
  }

  @override
  bool isDismissed(String season) =>
      _prefs.getStringList(_dismissed)?.contains(season) ?? false;

  @override
  Future<void> markApplied(String season, AppSkin before) async {
    await _prefs.setString(_before, before.name);
    await _prefs.setString(_applied, season);
  }

  @override
  Future<void> clearApplied() async {
    await _prefs.remove(_applied);
    await _prefs.remove(_before);
  }

  @override
  Future<void> dismiss(String season) async {
    final List<String> seasons = _prefs.getStringList(_dismissed) ?? <String>[];
    if (seasons.contains(season)) return;
    await _prefs.setStringList(_dismissed, <String>[...seasons, season]);
  }
}
