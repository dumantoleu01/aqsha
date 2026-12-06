// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'captured_payment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CapturedPayment _$CapturedPaymentFromJson(Map<String, dynamic> json) =>
    _CapturedPayment(
      id: json['id'] as String,
      kind: $enumDecode(_$CaptureKindEnumMap, json['kind']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      amount: (json['amount'] as num?)?.toDouble(),
      currency: json['currency'] as String?,
      merchant: json['merchant'] as String?,
      card: json['card'] as String?,
      app: json['app'] as String?,
      title: json['title'] as String?,
      subtitle: json['subtitle'] as String?,
      body: json['body'] as String?,
      categoryId: (json['categoryId'] as num?)?.toInt(),
      remember: json['remember'] as bool? ?? false,
      decidedBy: $enumDecodeNullable(
        _$CaptureDeciderEnumMap,
        json['decidedBy'],
        unknownValue: JsonKey.nullForUndefinedEnumValue,
      ),
      note: json['note'] as String?,
    );

Map<String, dynamic> _$CapturedPaymentToJson(_CapturedPayment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': _$CaptureKindEnumMap[instance.kind]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'amount': instance.amount,
      'currency': instance.currency,
      'merchant': instance.merchant,
      'card': instance.card,
      'app': instance.app,
      'title': instance.title,
      'subtitle': instance.subtitle,
      'body': instance.body,
      'categoryId': instance.categoryId,
      'remember': instance.remember,
      'decidedBy': _$CaptureDeciderEnumMap[instance.decidedBy],
      'note': instance.note,
    };

const _$CaptureKindEnumMap = {
  CaptureKind.wallet: 'wallet',
  CaptureKind.notification: 'notification',
};

const _$CaptureDeciderEnumMap = {
  CaptureDecider.user: 'user',
  CaptureDecider.rule: 'rule',
};
