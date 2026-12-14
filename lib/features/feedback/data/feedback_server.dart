import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

/// Адрес Cloudflare Worker из `tools/feedback_worker` (после `wrangler
/// deploy`). Не секрет: токены Telegram и Google Таблицы лежат в самом
/// Worker, в приложении их нет.
const String feedbackServer = 'https://aqsha-feedback.CHANGE-ME.workers.dev';

/// Имя Dio для отзывов в get_it: других сетевых клиентов в Aqsha пока нет,
/// но голый `Dio` в контейнере перепутался бы с будущими.
const String feedbackDio = 'feedback';

@module
abstract class FeedbackServerModule {
  @Named(feedbackDio)
  @lazySingleton
  Dio get dio => Dio(
    BaseOptions(
      baseUrl: feedbackServer,
      connectTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );
}
