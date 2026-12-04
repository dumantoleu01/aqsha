import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/features/categories/presentation/widgets/category_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pumpAvatar(
    WidgetTester tester,
    AppSkin skin, {
    int? color = 0xFF4CAF50,
    bool tile = false,
  }) => tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.of(skin, Brightness.light),
      home: Center(
        child: CategoryAvatar(
          iconCodePoint: Icons.shopping_cart.codePoint,
          colorValue: color,
          tile: tile,
        ),
      ),
    ),
  );

  BoxDecoration decorationOf(WidgetTester tester) =>
      tester
              .widget<Container>(
                find.descendant(
                  of: find.byType(CategoryAvatar),
                  matching: find.byType(Container),
                ),
              )
              .decoration!
          as BoxDecoration;

  Color iconColor(WidgetTester tester) =>
      tester.widget<Icon>(find.byIcon(Icons.shopping_cart)).color!;

  testWidgets('«Түн»: цвет категории — оттенок стиля, форма — скруглённая', (
    WidgetTester tester,
  ) async {
    await pumpAvatar(tester, AppSkin.tun);
    expect(iconColor(tester), const Color(0xFF17A864));
    expect(decorationOf(tester).shape, BoxShape.rectangle);
    expect(decorationOf(tester).borderRadius, isNotNull);
  });

  testWidgets('«Классика»: цвет из БД, круг', (WidgetTester tester) async {
    await pumpAvatar(tester, AppSkin.classic);
    expect(iconColor(tester), const Color(0xFF4CAF50));
    expect(decorationOf(tester).shape, BoxShape.circle);
  });

  testWidgets('«Pop»: плитка выбора залита цветом, значок — контрастный', (
    WidgetTester tester,
  ) async {
    await pumpAvatar(tester, AppSkin.pop, tile: true);
    expect(decorationOf(tester).color, const Color(0xFF22C55E));
    expect(iconColor(tester), const Color(0xFFFFFFFF));
  });

  testWidgets('без цвета — запасной цвет', (WidgetTester tester) async {
    await pumpAvatar(tester, AppSkin.tun, color: null);
    expect(
      iconColor(tester),
      AppTheme.of(AppSkin.tun, Brightness.light).colorScheme.outline,
    );
  });
}
