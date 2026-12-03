import 'package:injectable/injectable.dart';

import 'amount_keyword_push_parser.dart';

/// Парсер пуш-уведомлений Kaspi (и Halyk — та же схема текста).
///
/// ⚠️ Реальный текст пушей может отличаться — ключевые слова/regex
/// настраиваются по живым уведомлениям (фикстуры `test/fixtures/bank_pushes.json`).
@lazySingleton
class KaspiPushParser extends AmountKeywordPushParser {
  const KaspiPushParser();

  @override
  String get bankName => 'Kaspi';

  @override
  bool supports(String appOrPackage) {
    final String app = appOrPackage.toLowerCase();
    return app.contains('kaspi') || app.contains('halyk');
  }
}
