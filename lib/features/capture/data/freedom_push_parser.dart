import 'package:injectable/injectable.dart';

import 'amount_keyword_push_parser.dart';

/// Парсер пуш-уведомлений Freedom Bank (Freedom SuperApp, `ffinbank.MyFreedom`).
///
/// Сумма идёт со знаком («-2 600 ₸ Доступно …»), операция — в заголовке.
/// Реальные примеры — `test/fixtures/bank_pushes.json`, раздел `freedom`.
@lazySingleton
class FreedomPushParser extends AmountKeywordPushParser {
  const FreedomPushParser();

  @override
  String get bankName => 'Freedom';

  @override
  bool supports(String appOrPackage) =>
      appOrPackage.toLowerCase().contains('freedom');
}
