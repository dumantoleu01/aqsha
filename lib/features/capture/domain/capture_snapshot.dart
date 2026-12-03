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
    required List<SnapshotCategory> categories,
    required List<SnapshotKey> rules,
    required List<SnapshotKey> keywords,
  }) = _CaptureSnapshot;

  factory CaptureSnapshot.fromJson(Map<String, dynamic> json) =>
      _$CaptureSnapshotFromJson(json);

  static const int formatVersion = 1;
}

/// Расходная категория для окошка выбора.
@freezed
abstract class SnapshotCategory with _$SnapshotCategory {
  const factory SnapshotCategory({
    required int id,
    required String name,
    required String symbol,
    required int color,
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
