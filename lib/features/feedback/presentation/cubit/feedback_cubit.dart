import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/feedback_kind.dart';
import '../../domain/feedback_message.dart';
import '../../domain/feedback_repository.dart';
import 'feedback_state.dart';

/// «Обратная связь»: выбор типа и отправка одного отзыва.
@injectable
class FeedbackCubit extends Cubit<FeedbackState> {
  FeedbackCubit(this._repository) : super(const FeedbackState());

  final FeedbackRepository _repository;

  bool get _locked =>
      state.status == FeedbackStatus.sending ||
      state.status == FeedbackStatus.sent;

  void pickKind(FeedbackKind kind) {
    if (_locked) return;
    emit(state.copyWith(kind: kind));
  }

  /// Отправляет [text]; пустой текст и повтор во время отправки — мимо.
  Future<void> send({
    required String text,
    String contact = '',
    required String language,
  }) async {
    final String body = text.trim();
    if (_locked || body.isEmpty) return;
    final String reply = contact.trim();
    emit(state.copyWith(status: FeedbackStatus.sending));
    try {
      await _repository.send(
        FeedbackMessage(
          kind: state.kind,
          text: body,
          contact: reply.isEmpty ? null : reply,
          language: language,
        ),
      );
      emit(state.copyWith(status: FeedbackStatus.sent));
    } on FeedbackNotSent {
      emit(state.copyWith(status: FeedbackStatus.failed));
    }
  }
}
