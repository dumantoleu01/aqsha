import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/feedback_kind.dart';

part 'feedback_state.freezed.dart';

enum FeedbackStatus { editing, sending, sent, failed }

/// Экран «Обратная связь»: выбранный тип и ход отправки. Сам текст живёт в
/// полях ввода и приходит в `FeedbackCubit.send`.
@freezed
abstract class FeedbackState with _$FeedbackState {
  const factory FeedbackState({
    @Default(FeedbackKind.idea) FeedbackKind kind,
    @Default(FeedbackStatus.editing) FeedbackStatus status,
  }) = _FeedbackState;
}
