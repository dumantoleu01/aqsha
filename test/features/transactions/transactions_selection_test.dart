import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/features/transactions/domain/transactions_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'transactions_screen_harness.dart';

/// «Операции»: правка по тапу, режим выбора, перевод в ленте.
void main() {
  late int cash;

  setUp(() async => cash = await setUpLedger());
  tearDown(tearDownLedger);

  testWidgets('тап по записи открывает её правку', (WidgetTester tester) async {
    await pumpScreen(tester, AppSkin.tun);

    await tester.tap(find.text('MAGNUM'));
    await tester.pumpAndSettle();

    expect(find.text('правка 1'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('долгий тап — режим выбора; удаление с «Отменить»', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, AppSkin.tun);

    await tester.longPress(find.text('MAGNUM'));
    await tester.pumpAndSettle();
    expect(find.text('Выбрано: 1'), findsOneWidget);
    await tester.tap(find.text('Coffee Boom'));
    await tester.pumpAndSettle();
    expect(find.text('Выбрано: 2'), findsOneWidget);
    expect(money('на сумму − 4 750 ₸'), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, 'Удалить'));
    await tester.pumpAndSettle();
    expect(find.text('Удалить операции (2)?'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Удалить'));
    await settle(tester);
    expect(find.text('MAGNUM'), findsNothing);
    expect(find.text('Удалено операций: 2'), findsOneWidget);

    await tester.tap(find.text('Отменить'));
    await settle(tester);
    expect(find.text('MAGNUM'), findsOneWidget);
    expect(find.text('Выбрано: 2'), findsNothing);
    await unmount(tester);
  });

  testWidgets('в режиме выбора тап по дню выбирает весь день', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, AppSkin.tun);

    await tester.longPress(find.text('продукты на неделю'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('4 декабря'));
    await tester.pumpAndSettle();

    expect(find.text('Выбрано: 3'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('перевод: «со счёта → на счёт», сумма без знака', (
    WidgetTester tester,
  ) async {
    await getIt<TransactionsRepository>().createTransaction(
      accountId: 1,
      transferAccountId: cash,
      amountMinor: 5000000,
      type: EntryType.transfer,
      date: DateTime(2026, 12, 4, 3),
    );
    await pumpScreen(tester, AppSkin.tun);

    expect(find.text('Kaspi → Наличные'), findsOneWidget);
    expect(find.text('Перевод · вручную'), findsOneWidget);
    expect(money('50 000 ₸'), findsOneWidget);
    expect(money('− 4 750 ₸'), findsOneWidget); // итог дня без перевода
    await unmount(tester);
  });
}
