// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feedback_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FeedbackRequest _$FeedbackRequestFromJson(Map<String, dynamic> json) =>
    _FeedbackRequest(
      kind: $enumDecode(_$FeedbackKindEnumMap, json['kind']),
      text: json['text'] as String,
      contact: json['contact'] as String?,
      language: json['language'] as String,
      device: json['device'] as String,
      system: json['system'] as String,
      appVersion: json['appVersion'] as String,
    );

Map<String, dynamic> _$FeedbackRequestToJson(_FeedbackRequest instance) =>
    <String, dynamic>{
      'kind': _$FeedbackKindEnumMap[instance.kind]!,
      'text': instance.text,
      'contact': instance.contact,
      'language': instance.language,
      'device': instance.device,
      'system': instance.system,
      'appVersion': instance.appVersion,
    };

const _$FeedbackKindEnumMap = {
  FeedbackKind.bug: 'bug',
  FeedbackKind.idea: 'idea',
  FeedbackKind.other: 'other',
};
