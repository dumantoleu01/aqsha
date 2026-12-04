import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/skin_tokens.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/dala_month_block.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/spend_calendar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'signature_harness.dart';

void main() {
  const AppSkin dala = AppSkin.dala;
  final SkinTokens t = tokensOf(dala);

  /// Траты 1-го (1 000 ₸, самый затратный), 2-го — ноль, 4-го — 500 ₸;
  /// доход 31 000 ₸.
  Future<void> pump(WidgetTester tester) async {
    await pumpSignature(
      tester,
      dala,
      DalaMonthBlock(overview: signatureOverview(incomeMinor: 3100000)),
    );
    await tester.pumpAndSettle();
  }

  BoxDecoration cell(WidgetTester tester, int day) =>
      tester
              .widget<DecoratedBox>(find.byKey(SpendCalendar.dayKey(day)))
              .decoration
          as BoxDecoration;

  testWidgets('приветствие по времени суток, дата и траты месяца', (
    WidgetTester tester,
  ) async {
    await pump(tester);

    expect(find.text('Добрый день'), findsOneWidget); // 14:32
    expect(find.text('пятница, 4 декабря'), findsOneWidget);
    expect(findMoneyText(r'^1 500 ₸$'), findsOneWidget);
    expect(find.text('потрачено в этом месяце'), findsOneWidget);
  });

  testWidgets('остаток месяца и ≈ в день на оставшиеся 28 дней', (
    WidgetTester tester,
  ) async {
    await pump(tester);

    expect(find.text('Осталось в месяце · 28 дней'), findsOneWidget);
    expect(findMoneyText(r'^29 500 ₸$'), findsOneWidget);
    // 29 500 ₸ / 28 = 1 053,57 → 1 054 ₸.
    expect(findMoneyText(r'^≈ 1 054 ₸ в день$'), findsOneWidget);
  });

  testWidgets('календарь: дни недели с понедельника, 1-е — во вторник', (
    WidgetTester tester,
  ) async {
    await pump(tester);

    expect(find.byKey(SpendCalendar.dayKey(31)), findsOneWidget);
    expect(find.byKey(SpendCalendar.dayKey(32)), findsNothing);
    // 1 декабря 2026 — вторник: под «Вт», а не под «Пн».
    expect(
      tester.getCenter(find.byKey(SpendCalendar.dayKey(1))).dx,
      moreOrLessEquals(tester.getCenter(find.text('Вт')).dx, epsilon: 0.5),
    );
    expect(find.text('Желтоқсан'), findsNothing); // ru
    expect(find.text('Декабрь'), findsOneWidget);
  });

  testWidgets('интенсивность по тратам, сегодня рамкой, будущее контуром', (
    WidgetTester tester,
  ) async {
    await pump(tester);

    expect(cell(tester, 1).color, t.accent); // самый затратный день
    expect(cell(tester, 2).color, t.surface2); // без трат
    expect(cell(tester, 4).color, Color.lerp(t.surface2, t.accent, 0.5));
    expect(cell(tester, 4).border, isNotNull); // сегодня
    expect(cell(tester, 3).border, isNull);
    expect(cell(tester, 5).color, isNull); // будущее — без заливки
    expect(cell(tester, 5).border, isNotNull);
  });
}
