import 'capture_settings.dart';

/// Настройки автозаписи (`popupMode`, `showRecordedToast`).
abstract interface class CaptureSettingsRepository {
  CaptureSettings get current;

  /// Новые значения после каждого изменения (без текущего).
  Stream<CaptureSettings> watch();

  Future<void> setPopupMode(CapturePopupMode mode);

  Future<void> setShowRecordedToast(bool value);
}
