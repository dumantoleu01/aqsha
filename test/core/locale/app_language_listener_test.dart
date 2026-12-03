import 'package:aqsha/core/locale/app_language_listener.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('сообщает действующий язык приложения и его смену', (
    WidgetTester tester,
  ) async {
    final List<String> seen = <String>[];
    Widget app(Locale locale) => MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      builder: (BuildContext context, Widget? child) =>
          AppLanguageListener(onChanged: seen.add, child: child!),
      home: const SizedBox(),
    );

    await tester.pumpWidget(app(const Locale('kk')));
    await tester.pumpAndSettle();
    await tester.pumpWidget(app(const Locale('ru')));
    await tester.pumpAndSettle();
    await tester.pumpWidget(app(const Locale('ru')));
    await tester.pumpAndSettle();

    expect(seen, <String>['kk', 'ru']);
  });
}
