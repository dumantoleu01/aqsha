import 'package:injectable/injectable.dart';

import 'amount_keyword_push_parser.dart';

/// Парсер пуш-уведомлений Freedom Bank.
///
/// TODO(stage-6, Фаза 3): реальных пушей Freedom ещё нет — пока общая логика
/// «сумма + ключевые слова». Заменить синтетические фикстуры
/// (`test/fixtures/bank_pushes.json`, раздел `freedom`) на реальные и
/// донастроить разбор.
@lazySingleton
class FreedomPushParser extends AmountKeywordPushParser {
  const FreedomPushParser();

  @override
  String get bankName => 'Freedom';

  @override
  bool supports(String appOrPackage) =>
      appOrPackage.toLowerCase().contains('freedom');
}
