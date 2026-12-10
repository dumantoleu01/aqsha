import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/router/app_router.dart';
import 'package:aqsha/core/router/app_routes.dart';
import 'package:aqsha/features/import/domain/statement_text_reader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../features/import/bank_transfers_test.dart' show kaspiText;
import '../features/import/freedom_cards_test.dart' show threeCards;
import '../features/import/statement_test_env.dart';

/// Этап 13, фаза 2: предпросмотр выписки Freedom из трёх карт — заголовок
/// карты с остатком банка и «Создать «Freedom ••1111»», затем прокрутка до
/// закреплённого заголовка второй карты. Этап 14: выписка Kaspi в свой
/// счёт — «Начальный остаток: … → …».
Future<void> captureStatementCards(
  WidgetTester tester, {
  required Future<void> Function() settle,
  required Future<void> Function(String name) capture,
}) async {
  getIt
    ..unregister<StatementTextReader>()
    ..registerSingleton<StatementTextReader>(
      FakeStatementTextReader(threeCards),
    );
  appRouter.push(AppRoutes.statementImport, extra: fakePdf);
  await settle();
  await capture('29-13-statement-cards');
  await tester.drag(find.byType(CustomScrollView), const Offset(0, -2400));
  await settle();
  await capture('30-13-statement-second-card');
  appRouter.pop();
  await settle();

  getIt
    ..unregister<StatementTextReader>()
    ..registerSingleton<StatementTextReader>(
      FakeStatementTextReader(kaspiText),
    );
  appRouter.push(AppRoutes.statementImport, extra: fakePdf);
  await settle();
  await capture('32-14-kaspi-opening');
  appRouter.pop();
  await settle();
}
