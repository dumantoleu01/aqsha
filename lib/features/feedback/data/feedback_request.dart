import 'package:freezed_annotation/freezed_annotation.dart';

import '../domain/device_details.dart';
import '../domain/feedback_kind.dart';
import '../domain/feedback_message.dart';

part 'feedback_request.freezed.dart';
part 'feedback_request.g.dart';

/// Тело запроса к серверу отзывов — контракт с `tools/feedback_worker`.
/// Счета, операции и прочие данные кошелька сюда не попадают.
@freezed
abstract class FeedbackRequest with _$FeedbackRequest {
  const factory FeedbackRequest({
    required FeedbackKind kind,
    required String text,
    required String? contact,
    required String language,
    required String device,
    required String system,
    required String appVersion,
  }) = _FeedbackRequest;

  factory FeedbackRequest.of(FeedbackMessage message, DeviceDetails device) =>
      FeedbackRequest(
        kind: message.kind,
        text: message.text,
        contact: message.contact,
        language: message.language,
        device: device.model,
        system: device.system,
        appVersion: device.appVersion,
      );

  factory FeedbackRequest.fromJson(Map<String, dynamic> json) =>
      _$FeedbackRequestFromJson(json);
}
