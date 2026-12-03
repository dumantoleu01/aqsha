import 'package:aqsha/core/theme/app_motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('токены: 150 / 250 / 400 мс и кривые Material 3', () {
    expect(AppMotion.short, const Duration(milliseconds: 150));
    expect(AppMotion.medium, const Duration(milliseconds: 250));
    expect(AppMotion.long, const Duration(milliseconds: 400));
    expect(AppMotion.emphasized, Easing.emphasizedDecelerate);
    expect(AppMotion.standard, Easing.standard);
  });

  Future<(Duration, bool)> resolve(
    WidgetTester tester, {
    required bool reduce,
  }) async {
    late Duration duration;
    late bool reduced;
    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(disableAnimations: reduce),
        child: Builder(
          builder: (BuildContext context) {
            duration = AppMotion.of(context, AppMotion.medium);
            reduced = AppMotion.reduced(context);
            return const SizedBox();
          },
        ),
      ),
    );
    return (duration, reduced);
  }

  testWidgets('обычный режим — длительность как в токене', (
    WidgetTester tester,
  ) async {
    expect(await resolve(tester, reduce: false), (AppMotion.medium, false));
  });

  testWidgets('«Уменьшить движение» — длительность нулевая', (
    WidgetTester tester,
  ) async {
    expect(await resolve(tester, reduce: true), (Duration.zero, true));
  });
}
