import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/features/reports/presentation/charts/category_rank_row.dart';
import 'package:aqsha/features/transactions/presentation/transaction_search_screen.dart';
import 'package:aqsha/features/transactions/presentation/widgets/entry_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'reports_harness.dart';

void main() {
  setUp(setUpReports);
  tearDown(tearDownReports);

  testWidgets('Графики: рейтинг; тап по категории — её записи за период', (
    WidgetTester tester,
  ) async {
    await pumpReports(tester);
    expect(find.text('РЕЙТИНГ КАТЕГОРИЙ'), findsOneWidget);
    expect(find.byType(CategoryRankRow), findsNWidgets(2));
    expect(find.text('75%'), findsWidgets); // продукты: 6 000 из 8 000

    await tester.tap(find.byType(CategoryRankRow).first);
    await settleReports(tester);
    expect(find.byType(TransactionSearchScreen), findsOneWidget);
    // Только декабрьские продукты: ноябрьских и такси нет.
    expect(find.byType(EntryTile), findsOneWidget);
    expect(find.textContaining('Период: 1–31 декабря'), findsOneWidget);
    expect(find.text('Найдено 1 · за период'), findsOneWidget);
    await unmountReports(tester);
  });

  testWidgets('Динамика: те же дни прошлого месяца и сравнение', (
    WidgetTester tester,
  ) async {
    await pumpReports(tester);
    await tester.tap(find.text('Динамика'));
    await settleReports(tester);

    expect(find.text('за 1–17 декабря'), findsOneWidget);
    expect(
      find.text('на 100% больше, чем в предыдущем месяце'),
      findsOneWidget,
    );
    expect(find.textContaining('те же дни: 1–17 ноября'), findsOneWidget);
    expect(find.textContaining('прогноз'), findsOneWidget);
    await unmountReports(tester);
  });

  testWidgets('Статистика: баланс месяца без переводов', (
    WidgetTester tester,
  ) async {
    await pumpReports(tester);
    await tester.tap(find.text('Статистика'));
    await settleReports(tester);
    // Декабрь: 450 000 − 8 000.
    expect(find.textContaining(RegExp(r'^\+442\s000$')), findsOneWidget);
    await unmountReports(tester);
  });

  testWidgets('Бюджеты: общий бюджет задаётся формой и виден кольцом', (
    WidgetTester tester,
  ) async {
    await pumpReports(tester);
    await tester.tap(find.text('Бюджеты'));
    await settleReports(tester);
    expect(find.textContaining('Задайте общий бюджет'), findsOneWidget);

    await tester.tap(find.textContaining('Задайте общий бюджет'));
    await settleReports(tester);
    await tester.enterText(find.byType(TextField), '300000');
    await tester.tap(find.text('Сохранить'));
    await settleReports(tester);

    expect(find.text('Осталось до конца месяца'), findsOneWidget);
    expect(find.text('3%'), findsOneWidget); // 8 000 из 300 000
    expect(find.textContaining('меньше темпа'), findsOneWidget);
    await unmountReports(tester);
  });

  for (final Brightness b in Brightness.values) {
    testWidgets('«Классика» (${b.name}): все сегменты строятся', (
      WidgetTester tester,
    ) async {
      await pumpReports(tester, skin: AppSkin.classic, brightness: b);
      await tester.tap(find.text('Динамика'));
      await settleReports(tester);
      for (final String tab in <String>['Статистика', 'Бюджеты']) {
        await tester.tap(find.text(tab));
        await settleReports(tester);
      }
      expect(tester.takeException(), isNull);
      await unmountReports(tester);
    });
  }
}
