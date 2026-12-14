import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../domain/device_details.dart';
import '../domain/feedback_message.dart';
import '../domain/feedback_repository.dart';
import 'feedback_request.dart';
import 'feedback_server.dart';

/// Отправляет отзыв на Cloudflare Worker; дальше он сам кладёт его в
/// Telegram и Google Таблицу.
@LazySingleton(as: FeedbackRepository)
class WorkerFeedbackRepository implements FeedbackRepository {
  WorkerFeedbackRepository(@Named(feedbackDio) this._dio, this._device);

  final Dio _dio;
  final DeviceDetailsSource _device;

  @override
  Future<void> send(FeedbackMessage message) async {
    final DeviceDetails device = await _device.read();
    try {
      await _dio.post<void>(
        '/feedback',
        data: FeedbackRequest.of(message, device).toJson(),
      );
    } on DioException {
      throw const FeedbackNotSent();
    }
  }
}
