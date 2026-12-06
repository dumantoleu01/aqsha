import 'package:freezed_annotation/freezed_annotation.dart';

part 'captured_payment.freezed.dart';
part 'captured_payment.g.dart';

/// Триггер автозаписи: «Кошелёк» (Apple Pay) или «Уведомление» (пуш банка).
enum CaptureKind { wallet, notification }

/// Кто выбрал категорию: пользователь в окошке или запомненное правило.
enum CaptureDecider { user, rule }

/// Оплата из «входящих» iOS (`capture_inbox/*.json`) или пуш Android.
///
/// Поля и их имена — строго по контракту `docs/ios-autocapture.md`, §1.
@freezed
abstract class CapturedPayment with _$CapturedPayment {
  const factory CapturedPayment({
    required String id,
    required CaptureKind kind,
    required DateTime createdAt,
    double? amount,
    String? currency,
    String? merchant,
    String? card,
    String? app,
    String? title,
    String? subtitle,
    String? body,
    int? categoryId,
    @Default(false) bool remember,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    CaptureDecider? decidedBy,

    /// Заметка, которую пользователь написал в окошке («бензин»).
    String? note,
  }) = _CapturedPayment;

  factory CapturedPayment.fromJson(Map<String, dynamic> json) =>
      _$CapturedPaymentFromJson(json);
}
