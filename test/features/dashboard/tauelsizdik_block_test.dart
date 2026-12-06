import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/ui/live_amount.dart';
import 'package:aqsha/features/dashboard/presentation/widgets/tauelsizdik_block.dart';
import 'package:aqsha/features/festive/domain/independence_years.dart';
import 'package:aqsha/features/festive/presentation/widgets/person_of_day_card.dart';
import 'package:aqsha/features/festive/presentation/widgets/shanyrak_ring.dart';
import 'package:flutter_test/flutter_test.dart';

import 'signature_harness.dart';

void main() {
  const AppSkin tau = AppSkin.tauelsizdik;

  test('лет Независимости: 35 с декабря 2026 до ноября 2027', () {
    expect(independenceYears(DateTime(2026, 12, 16)), 35);
    expect(independenceYears(DateTime(2027, 6, 1)), 35);
    expect(independenceYears(DateTime(2027, 12, 1)), 36);
  });

  testWidgets('месяц, «35 жыл», шаңырақ, «живая» сумма и плашка темпа', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await pumpSignature(
      tester,
      tau,
      TauelsizdikBlock(
        overview: signatureOverview(budgets: const <int, int>{1: 3100000}),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Декабрь · потрачено'), findsOneWidget);
    expect(find.text('35 жыл'), findsOneWidget);
    expect(find.byType(ShanyrakRing), findsOneWidget);
    expect(find.byType(LiveAmount), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(r'^1\s500\s₸$')), findsOneWidget);
    expect(findMoneyText('на 2 500 ₸ меньше темпа'), findsOneWidget);
    expect(find.byType(PersonOfDayCard), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('личность дня 4 декабря — Суюнбай; стрелки листают по кругу', (
    WidgetTester tester,
  ) async {
    await pumpSignature(
      tester,
      tau,
      TauelsizdikBlock(overview: signatureOverview()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Суюнбай Аронулы'), findsOneWidget);
    expect(findMoneyText('3 ₸ · банкнота 1993 года'), findsOneWidget);
    expect(find.textContaining('Джамбул'), findsOneWidget);

    await tester.tap(find.byTooltip('Следующая личность'));
    await tester.pumpAndSettle();
    expect(find.text('Курмангазы Сагырбайулы'), findsOneWidget);

    await tester.tap(find.byTooltip('Предыдущая личность'));
    await tester.tap(find.byTooltip('Предыдущая личность'));
    await tester.pumpAndSettle();
    expect(find.text('Аль-Фараби'), findsOneWidget);

    await tester.tap(find.byTooltip('Предыдущая личность'));
    await tester.pumpAndSettle();
    expect(find.text('Абылай-хан'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('«Уменьшить движение» — символ сразу целиком', (
    WidgetTester tester,
  ) async {
    await pumpSignature(
      tester,
      tau,
      TauelsizdikBlock(overview: signatureOverview()),
      reduceMotion: true,
    );
    await tester.pump();
    expect(tester.binding.hasScheduledFrame, isFalse);
  });
}
