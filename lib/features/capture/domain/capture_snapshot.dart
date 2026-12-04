import 'package:freezed_annotation/freezed_annotation.dart';

import 'capture_settings.dart';

part 'capture_snapshot.freezed.dart';
part 'capture_snapshot.g.dart';

/// Снимок для Swift: `capture_snapshot.json` (контракт, §2).
@freezed
abstract class CaptureSnapshot with _$CaptureSnapshot {
  // Вложенные списки сериализуются в Map (freezed переносит аннотацию).
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true)
  const factory CaptureSnapshot({
    @Default(CaptureSnapshot.formatVersion) int version,
    required String lang,
    required CapturePopupMode popupMode,
    required bool showRecordedToast,

    /// Тема Aqsha (`system` / `light` / `dark`): окошко рисуется в ней же.
    @Default('system') String theme,

    /// Стиль Aqsha (`AppSkin.name`: tun / dala / pop / classic).
    required String skin,

    /// Цвета стиля для окошка — светлые и тёмные.
    required SnapshotPalette palette,
    required List<SnapshotCategory> categories,
    required List<SnapshotKey> rules,
    required List<SnapshotKey> keywords,
  }) = _CaptureSnapshot;

  factory CaptureSnapshot.fromJson(Map<String, dynamic> json) =>
      _$CaptureSnapshotFromJson(json);

  static const int formatVersion = 1;
}

/// Цвета стиля для окошка: светлая и тёмная тема.
@freezed
abstract class SnapshotPalette with _$SnapshotPalette {
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true)
  const factory SnapshotPalette({
    required SnapshotColors light,
    required SnapshotColors dark,
  }) = _SnapshotPalette;

  factory SnapshotPalette.fromJson(Map<String, dynamic> json) =>
      _$SnapshotPaletteFromJson(json);
}

/// Цвета окошка в одной теме (ARGB, как `Color.toARGB32()`).
@freezed
abstract class SnapshotColors with _$SnapshotColors {
  const factory SnapshotColors({
    required int surface,
    required int ink,
    required int muted,
    required int accent,
    required int accentContainer,
    required int onAccentContainer,
  }) = _SnapshotColors;

  factory SnapshotColors.fromJson(Map<String, dynamic> json) =>
      _$SnapshotColorsFromJson(json);
}

/// Расходная категория для окошка выбора.
@freezed
abstract class SnapshotCategory with _$SnapshotCategory {
  const factory SnapshotCategory({
    required int id,
    required String name,
    required String symbol,

    /// Цвет в стиле снимка для светлой темы (ARGB).
    required int color,

    /// Тот же цвет для тёмной темы.
    required int colorDark,
    required int usage,
  }) = _SnapshotCategory;

  factory SnapshotCategory.fromJson(Map<String, dynamic> json) =>
      _$SnapshotCategoryFromJson(json);
}

/// Ключ продавца → категория (`rules` — целиком, `keywords` — вхождение).
@freezed
abstract class SnapshotKey with _$SnapshotKey {
  const factory SnapshotKey({required String key, required int categoryId}) =
      _SnapshotKey;

  factory SnapshotKey.fromJson(Map<String, dynamic> json) =>
      _$SnapshotKeyFromJson(json);
}
