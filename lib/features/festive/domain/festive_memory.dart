import '../../../core/theme/app_skin.dart';

/// Что помним о праздничных стилях между запусками.
abstract interface class FestiveMemory {
  /// Сезон (`FestiveSeason.key`), чей стиль включён баннером; `null` — нет.
  String? get appliedSeason;

  /// Стиль до праздника — его вернём, когда окно кончится.
  AppSkin? get skinBefore;

  /// На баннер сезона [season] ответили «Не сейчас».
  bool isDismissed(String season);

  Future<void> markApplied(String season, AppSkin before);

  Future<void> clearApplied();

  Future<void> dismiss(String season);
}
