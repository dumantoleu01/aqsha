import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/ui/live_amount.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/pace_chart.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/qara_block.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'signature_harness.dart';

void main() {
  const AppSkin qara = AppSkin.qara;

  testWidgets('сумма, «−63 % к темпу» цветом дохода, график, «Записать трату»', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    // Бюджеты 31 000 ₸: темп на 4-е — 4 000 ₸, потрачено 1 500 ₸ → −62,5 %.
    await pumpSignature(
      tester,
      qara,
      QaraBlock(
        overview: signatureOverview(budgets: const <int, int>{1: 3100000}),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Декабрь · потрачено'), findsOneWidget);
    expect(find.byType(LiveAmount), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(r'^1\s500\s₸$')), findsOneWidget);
    final Finder pill = find.textContaining(RegExp(r'^−63\s% к темпу$'));
    expect(pill, findsOneWidget);
    final Container box = tester.widget(
      find.ancestor(of: pill, matching: find.byType(Container)).first,
    );
    expect((box.decoration! as BoxDecoration).color, tokensOf(qara).income);
    expect(find.byType(PaceChart), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Записать трату'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('быстрее темпа — «+N %» цветом ошибки; без темпа — без плашки', (
    WidgetTester tester,
  ) async {
    await pumpSignature(
      tester,
      qara,
      QaraBlock(
        overview: signatureOverview(
          byDay: const <int, int>{1: 1000000},
          budgets: const <int, int>{1: 3100000},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining(RegExp(r'^\+150\s% к темпу$')), findsOneWidget);

    await pumpSignature(
      tester,
      qara,
      QaraBlock(
        key: const ValueKey<String>('без темпа'),
        overview: signatureOverview(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('к темпу'), findsNothing);
  });
}
