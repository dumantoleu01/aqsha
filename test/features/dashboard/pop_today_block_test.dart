import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/allowance_ring.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/category_bubbles.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/pop_today_block.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'signature_harness.dart';

void main() {
  const AppSkin pop = AppSkin.pop;

  double ringShare(WidgetTester tester) =>
      (tester
                  .widget<CustomPaint>(
                    find.descendant(
                      of: find.byType(AllowanceRing),
                      matching: find.byType(CustomPaint),
                    ),
                  )
                  .painter!
              as AllowanceRingPainter)
          .share;

  testWidgets('«можно сегодня» в кольце и «из N ₸»', (
    WidgetTester tester,
  ) async {
    // Бюджеты 31 000 ₸: до вчера 1 000 ₸, осталось 28 дней →
    // 1 071,42 ₸ на сегодня, сегодня уже 500 ₸ → 571,42 ₸.
    await pumpSignature(
      tester,
      pop,
      PopTodayBlock(
        overview: signatureOverview(budgets: const <int, int>{1: 3100000}),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Можно потратить сегодня'), findsOneWidget);
    expect(findMoneyText(r'^571 ₸$'), findsOneWidget);
    expect(findMoneyText(r'^из 1 071 ₸$'), findsOneWidget);
    expect(ringShare(tester), closeTo(57142 / 107142, 1e-9));
  });

  testWidgets('кольцо заполняется; при «Уменьшить движение» — сразу', (
    WidgetTester tester,
  ) async {
    final Widget block = PopTodayBlock(
      overview: signatureOverview(budgets: const <int, int>{1: 3100000}),
    );
    await pumpSignature(tester, pop, block);
    await tester.pump(const Duration(milliseconds: 200));
    expect(ringShare(tester), lessThan(0.5));

    await pumpSignature(
      tester,
      pop,
      KeyedSubtree(key: const ValueKey<String>('reduced'), child: block),
      reduceMotion: true,
    );
    await tester.pump();
    expect(ringShare(tester), closeTo(57142 / 107142, 1e-9));
  });

  testWidgets('ни бюджетов, ни дохода — подсказка вместо расчёта', (
    WidgetTester tester,
  ) async {
    await pumpSignature(
      tester,
      pop,
      PopTodayBlock(overview: signatureOverview()),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Добавьте доход или бюджет'), findsOneWidget);
  });

  testWidgets('пузыри: до шести категорий, проценты, сверх лимита — ошибкой', (
    WidgetTester tester,
  ) async {
    await pumpSignature(
      tester,
      pop,
      PopTodayBlock(
        overview: signatureOverview(
          byCategory: const <int, int>{1: 100000, 2: 50000},
          budgets: const <int, int>{1: 80000},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(CategoryBubbles.bubbleKey(1)), findsOneWidget);
    expect(find.byKey(CategoryBubbles.bubbleKey(2)), findsOneWidget);
    expect(find.text('Кат 1'), findsOneWidget);
    final Finder over = find.text('125%');
    expect(over, findsOneWidget);
    expect(textColor(tester, over), tokensOf(pop).error);
    expect(find.bySemanticsLabel(RegExp('сверх лимита')), findsOneWidget);
    // Без бюджета — доля от всех трат: 500 / 1 500.
    expect(find.text('33%'), findsOneWidget);
  });
}
