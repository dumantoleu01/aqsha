import 'package:injectable/injectable.dart';

import 'amount_keyword_push_parser.dart';

/// Парсер пуш-уведомлений Kaspi.
///
/// ⚠️ Реальный текст пушей может отличаться — ключевые слова/regex
/// настраиваются по живым уведомлениям (фикстуры `test/fixtures/bank_pushes.json`).
/// Halyk — отдельный [HalykPushParser]: у него другое приложение и описание.
@lazySingleton
class KaspiPushParser extends AmountKeywordPushParser {
  const KaspiPushParser();

  @override
  String get bankName => 'Kaspi';

  @override
  bool supports(String appOrPackage) =>
      appOrPackage.toLowerCase().contains('kaspi');
}
