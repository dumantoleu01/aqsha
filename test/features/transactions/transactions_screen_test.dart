import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/ui/ornament_divider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'transactions_screen_harness.dart';

/// «Операции» за месяц (B1): шапка месяца, итоги, дни, свайп, выбор месяца.
void main() {
  setUp(setUpLedger);
  tearDown(tearDownLedger);

  testWidgets('Түн: месяц в шапке, итоги месяца, итог дня крупно', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, AppSkin.tun);

    expect(find.textContaining('Декабрь'), findsOneWidget);
    // Итоги месяца без переводов: расходы, доходы, баланс.
    expect(money('12 740 ₸'), findsOneWidget);
    expect(money('450 000 ₸'), findsOneWidget);
    expect(money(r'\+ 437 260 ₸'), findsOneWidget);
    // День: дата, день недели и итог дня; доход дня — отдельно.
    expect(find.text('4 декабря'), findsOneWidget);
    expect(find.text('пт · сегодня'), findsOneWidget);
    expect(money('− 4 750 ₸'), findsOneWidget);
    expect(find.text('чт · вчера'), findsOneWidget);
    expect(money('− 7 990 ₸'), findsNWidgets(2)); // итог дня и запись
    expect(money(r'\+ 450 000 ₸'), findsNWidgets(2));
    expect(inCard('MAGNUM'), findsOneWidget);
    expect(
      tester.widget<Card>(inCard('MAGNUM')),
      same(tester.widget<Card>(inCard('Coffee Boom'))),
    );
    expect(find.byType(OrnamentDivider), findsNothing);
    await unmount(tester);
  });

  testWidgets(
    'заголовок записи — заметка, подпись — категория · счёт · источник',
    (WidgetTester tester) async {
      await pumpScreen(tester, AppSkin.tun);

      expect(find.text('продукты на неделю'), findsOneWidget);
      expect(find.text('Продукты · Kaspi · Apple Pay'), findsOneWidget);
      expect(find.text('Kaspi · вручную'), findsNWidgets(3));
      await unmount(tester);
    },
  );

  testWidgets('свайп вправо — прошлый месяц, влево — обратно; будущих нет', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, AppSkin.tun);

    await tester.fling(find.byType(PageView), const Offset(300, 0), 1000);
    await settle(tester);
    expect(find.textContaining('Ноябрь'), findsOneWidget);
    expect(find.text('Galmart'), findsOneWidget);

    await tester.fling(find.byType(PageView), const Offset(-300, 0), 1000);
    await settle(tester);
    await tester.fling(find.byType(PageView), const Offset(-300, 0), 1000);
    await settle(tester);
    expect(find.textContaining('Декабрь'), findsOneWidget);
    expect(find.text('MAGNUM'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('пустой месяц — понятное пустое состояние', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, AppSkin.tun);

    for (int i = 0; i < 2; i++) {
      await tester.fling(find.byType(PageView), const Offset(300, 0), 1000);
      await settle(tester);
    }
    expect(find.textContaining('Октябрь'), findsOneWidget);
    expect(find.text('В этом месяце записей нет'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets(
    'тап по месяцу — сетка месяцев с расходами; выбор открывает месяц',
    (WidgetTester tester) async {
      await pumpScreen(tester, AppSkin.tun);

      await tester.tap(find.textContaining('Декабрь'));
      await settle(tester);
      expect(find.text('Этот месяц'), findsOneWidget);
      expect(money('6 100 ₸'), findsOneWidget); // расходы ноября под «Нояб»
      await tester.tap(find.text('Нояб'));
      await settle(tester);

      expect(find.textContaining('Ноябрь'), findsOneWidget);
      expect(find.text('Galmart'), findsOneWidget);
      await unmount(tester);
    },
  );

  testWidgets('иконки: поиск и календарь открытого месяца', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, AppSkin.tun);

    await tester.tap(find.byTooltip('Календарь'));
    await settle(tester);
    expect(find.text('календарь 2026-12'), findsOneWidget);
    GoRouter.of(tester.element(find.text('календарь 2026-12'))).pop();
    await settle(tester);
    await tester.tap(find.byTooltip('Поиск'));
    await settle(tester);
    expect(find.text('поиск'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('Дала: даты дней антиквой и орнамент под заголовком', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, AppSkin.dala);

    expect(
      tester.widget<Text>(find.text('4 декабря')).style?.fontFamily,
      'Georgia',
    );
    expect(find.byType(OrnamentDivider), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('Классика: без итога дня и без карточек дней', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, AppSkin.classic);

    expect(find.text('Сегодня'), findsOneWidget);
    expect(money('− 4 750 ₸'), findsNothing);
    expect(inCard('MAGNUM'), findsNothing);
    expect(find.byType(OrnamentDivider), findsNothing);
    await unmount(tester);
  });
}
