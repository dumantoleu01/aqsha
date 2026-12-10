import 'package:aqsha/core/theme/app_skin.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'transactions_screen_harness.dart';

/// «Операции» по счёту: «Все счета ▾» над лентой, выбор в шторке, остаток
/// выбранного, сброс, календарь по тому же счёту.
void main() {
  late int cash;

  setUp(() async => cash = await setUpLedger());
  tearDown(tearDownLedger);

  Future<void> pick(WidgetTester tester, String chip, String account) async {
    await tester.tap(find.text(chip));
    await settle(tester);
    await tester.tap(find.widgetWithText(CheckboxListTile, account));
    await tester.pump();
    await tester.tap(find.text('Готово'));
    await settle(tester);
  }

  testWidgets('сначала — все счета, остатка нет', (WidgetTester tester) async {
    await pumpScreen(tester, AppSkin.tun);

    expect(find.text('Все счета'), findsOneWidget);
    expect(find.textContaining('Остаток'), findsNothing);
    expect(find.text('MAGNUM'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('выбрал «Наличные» — пусто, остаток 0; ✕ — снова всё', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, AppSkin.tun);

    await pick(tester, 'Все счета', 'Наличные');
    expect(find.text('Счёт: Наличные'), findsOneWidget);
    expect(money('Остаток 0 ₸'), findsOneWidget);
    expect(find.text('В этом месяце записей нет'), findsOneWidget);
    expect(find.text('MAGNUM'), findsNothing);

    await tester.tap(find.byTooltip('Убрать фильтр'));
    await settle(tester);
    expect(find.text('Все счета'), findsOneWidget);
    expect(find.text('MAGNUM'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('Kaspi: его записи и остаток; календарь — по Kaspi', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, AppSkin.tun);

    await pick(tester, 'Все счета', 'Kaspi');
    expect(find.text('Счёт: Kaspi'), findsOneWidget);
    // 450 000 − 3 500 − 1 250 − 7 990 − 6 100 (ноябрь).
    expect(money('Остаток 431 160 ₸'), findsOneWidget);
    expect(find.text('MAGNUM'), findsOneWidget);

    await tester.tap(find.byTooltip('Календарь'));
    await settle(tester);
    expect(find.text('календарь 2026-12${cash - 1}'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('Пёстрый стиль: строка счёта на месте', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, AppSkin.pop);

    await pick(tester, 'Все счета', 'Kaspi');
    expect(find.text('Счёт: Kaspi'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });
}
