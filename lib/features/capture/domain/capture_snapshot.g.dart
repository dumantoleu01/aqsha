// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'capture_snapshot.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CaptureSnapshot _$CaptureSnapshotFromJson(Map<String, dynamic> json) =>
    _CaptureSnapshot(
      version:
          (json['version'] as num?)?.toInt() ?? CaptureSnapshot.formatVersion,
      lang: json['lang'] as String,
      popupMode: $enumDecode(_$CapturePopupModeEnumMap, json['popupMode']),
      showRecordedToast: json['showRecordedToast'] as bool,
      theme: json['theme'] as String? ?? 'system',
      categories: (json['categories'] as List<dynamic>)
          .map((e) => SnapshotCategory.fromJson(e as Map<String, dynamic>))
          .toList(),
      rules: (json['rules'] as List<dynamic>)
          .map((e) => SnapshotKey.fromJson(e as Map<String, dynamic>))
          .toList(),
      keywords: (json['keywords'] as List<dynamic>)
          .map((e) => SnapshotKey.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CaptureSnapshotToJson(_CaptureSnapshot instance) =>
    <String, dynamic>{
      'version': instance.version,
      'lang': instance.lang,
      'popupMode': _$CapturePopupModeEnumMap[instance.popupMode]!,
      'showRecordedToast': instance.showRecordedToast,
      'theme': instance.theme,
      'categories': instance.categories.map((e) => e.toJson()).toList(),
      'rules': instance.rules.map((e) => e.toJson()).toList(),
      'keywords': instance.keywords.map((e) => e.toJson()).toList(),
    };

const _$CapturePopupModeEnumMap = {
  CapturePopupMode.snippet: 'snippet',
  CapturePopupMode.choice: 'choice',
  CapturePopupMode.none: 'none',
};

_SnapshotCategory _$SnapshotCategoryFromJson(Map<String, dynamic> json) =>
    _SnapshotCategory(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      symbol: json['symbol'] as String,
      color: (json['color'] as num).toInt(),
      usage: (json['usage'] as num).toInt(),
    );

Map<String, dynamic> _$SnapshotCategoryToJson(_SnapshotCategory instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'symbol': instance.symbol,
      'color': instance.color,
      'usage': instance.usage,
    };

_SnapshotKey _$SnapshotKeyFromJson(Map<String, dynamic> json) => _SnapshotKey(
  key: json['key'] as String,
  categoryId: (json['categoryId'] as num).toInt(),
);

Map<String, dynamic> _$SnapshotKeyToJson(_SnapshotKey instance) =>
    <String, dynamic>{'key': instance.key, 'categoryId': instance.categoryId};
