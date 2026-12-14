import 'feedback_message.dart';

/// Куда уходят отзывы. Реализация — `WorkerFeedbackRepository`.
abstract interface class FeedbackRepository {
  /// Отправляет [message]; не дошло — [FeedbackNotSent].
  Future<void> send(FeedbackMessage message);
}

/// Отзыв не дошёл: нет интернета, сервер не ответил или ответил ошибкой.
final class FeedbackNotSent implements Exception {
  const FeedbackNotSent();
}
