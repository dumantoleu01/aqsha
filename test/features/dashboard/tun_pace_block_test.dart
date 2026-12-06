import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/ui/live_amount.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/pace_chart.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/tun_pace_block.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'signature_harness.dart';

void main() {
  const AppSkin tun = AppSkin.tun;

  testWidgets('месяц, сумма трат и «меньше темпа» цветом дохода', (
    WidgetTester tester,
  ) async {
    // Бюджеты 31 000 ₸: темп на 4-е — 4 000 ₸, потрачено 1 500 ₸.
    await pumpSignature(
      tester,
      tun,
      TunPaceBlock(
        overview: signatureOverview(budgets: const <int, int>{1: 3100000}),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Декабрь · потрачено'), findsOneWidget);
    expect(findMoneyText(r'^1 500 ₸$'), findsOneWidget);
    final Finder pill = findMoneyText('на 2 500 ₸ меньше темпа');
    expect(pill, findsOneWidget);
    expect(textColor(tester, pill), tokensOf(tun).income);
    // Треугольник — значком: глиф «▼» есть не во всех шрифтах.
    expect(find.byIcon(Icons.arrow_drop_down_rounded), findsOneWidget);
  });

  testWidgets('больше темпа — цветом ошибки', (WidgetTester tester) async {
    await pumpSignature(
      tester,
      tun,
      TunPaceBlock(
        overview: signatureOverview(
          byDay: const <int, int>{1: 1000000},
          budgets: const <int, int>{1: 3100000},
        ),
      ),
    );
    await tester.pumpAndSettle();

    final Finder pill = findMoneyText('на 6 000 ₸ больше темпа');
    expect(pill, findsOneWidget);
    expect(textColor(tester, pill), tokensOf(tun).error);
    expect(find.byIcon(Icons.arrow_drop_up_rounded), findsOneWidget);
  });

  testWidgets('без бюджетов и прошлого месяца — без плашки темпа', (
    WidgetTester tester,
  ) async {
    await pumpSignature(
      tester,
      tun,
      TunPaceBlock(overview: signatureOverview()),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('темпа'), findsNothing);
    expect(find.byType(PaceChart), findsOneWidget);
  });

  testWidgets('подписи оси: начало месяца, сегодня, конец месяца', (
    WidgetTester tester,
  ) async {
    await pumpSignature(
      tester,
      tun,
      TunPaceBlock(overview: signatureOverview()),
    );
    await tester.pumpAndSettle();

    expect(find.text('1 дек.'), findsOneWidget);
    expect(find.text('31 дек.'), findsOneWidget);
    expect(find.text('сегодня'), findsOneWidget);
  });

  testWidgets('график прорисовывается; при «Уменьшить движение» — сразу', (
    WidgetTester tester,
  ) async {
    double progress() =>
        (tester
                    .widget<CustomPaint>(
                      find.descendant(
                        of: find.byType(PaceChart),
                        matching: find.byType(CustomPaint),
                      ),
                    )
                    .painter!
                as PaceChartPainter)
            .progress;

    await pumpSignature(
      tester,
      tun,
      TunPaceBlock(overview: signatureOverview()),
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(progress(), lessThan(1));
    await tester.pumpAndSettle();
    expect(progress(), 1);

    await pumpSignature(
      tester,
      tun,
      TunPaceBlock(
        key: const ValueKey<String>('reduced'),
        overview: signatureOverview(),
      ),
      reduceMotion: true,
    );
    await tester.pump();
    expect(progress(), 1);
  });

  testWidgets('новые стили: сумма «живая», у старых — обычный текст', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await pumpSignature(
      tester,
      AppSkin.qara,
      TunPaceBlock(overview: signatureOverview(), live: true),
    );
    await tester.pumpAndSettle();
    expect(find.byType(LiveAmount), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(r'^1\s500\s₸$')), findsOneWidget);

    await pumpSignature(
      tester,
      tun,
      TunPaceBlock(overview: signatureOverview()),
    );
    await tester.pumpAndSettle();
    expect(find.byType(LiveAmount), findsNothing);
    semantics.dispose();
  });
}
