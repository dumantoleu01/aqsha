import 'package:freezed_annotation/freezed_annotation.dart';

part 'capture_settings.freezed.dart';

/// Как iOS спрашивает категорию после оплаты (контракт, `popupMode`).
enum CapturePopupMode {
  /// Карточка с кнопками (iOS 26+).
  snippet,

  /// Системный список (iOS 26+).
  choice,

  /// Без окошка — только черновик.
  none,
}

/// Настройки автозаписи, которые читает Swift из снимка.
@freezed
abstract class CaptureSettings with _$CaptureSettings {
  const factory CaptureSettings({
    @Default(CapturePopupMode.snippet) CapturePopupMode popupMode,

    /// Показывать короткое «Записано», когда место знакомое.
    @Default(true) bool showRecordedToast,
  }) = _CaptureSettings;
}
