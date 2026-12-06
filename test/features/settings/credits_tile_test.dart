import 'package:aqsha/features/settings/presentation/widgets/credits_tile.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('«Благодарности» открывают страницу лицензий', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('ru'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(body: CreditsTile()),
      ),
    );

    expect(find.text('Благодарности'), findsOneWidget);
    expect(find.textContaining('Inter'), findsOneWidget);

    await tester.tap(find.byType(CreditsTile));
    await tester.pumpAndSettle();

    expect(find.byType(LicensePage), findsOneWidget);
  });
}
