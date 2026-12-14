import 'package:freezed_annotation/freezed_annotation.dart';

import 'feedback_kind.dart';

part 'feedback_message.freezed.dart';

/// Отзыв, который человек написал в «Настройки → Обратная связь».
@freezed
abstract class FeedbackMessage with _$FeedbackMessage {
  const factory FeedbackMessage({
    required FeedbackKind kind,
    required String text,

    /// Как ответить (Telegram, почта); `null` — человек не оставил.
    String? contact,

    /// Язык интерфейса (`kk` / `ru`): на нём и отвечать.
    required String language,
  }) = _FeedbackMessage;
}
