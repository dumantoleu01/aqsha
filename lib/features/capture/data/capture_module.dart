import 'package:injectable/injectable.dart';

import '../domain/bank_push_parser.dart';
import 'freedom_push_parser.dart';
import 'halyk_push_parser.dart';
import 'kaspi_push_parser.dart';

/// Регистрация списка парсеров пушей банков для DI.
@module
abstract class CaptureModule {
  @lazySingleton
  List<BankPushParser> bankPushParsers(
    KaspiPushParser kaspi,
    FreedomPushParser freedom,
  ) => <BankPushParser>[kaspi, freedom, const HalykPushParser()];
}
