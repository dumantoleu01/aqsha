import 'package:aqsha/features/tester_notes/domain/tester_release.dart';
import 'package:aqsha/features/tester_notes/domain/tester_releases.dart';
import 'package:aqsha/features/tester_notes/presentation/tester_notes_screen.dart';
import 'package:aqsha/features/tester_notes/presentation/widgets/tester_notes_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _app(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  test('обычная сборка — без страницы для теста', () {
    expect(kTesterBuild, isFalse);
  });

  test('у каждой сборки есть название и пункты', () {
    expect(testerReleases, isNotEmpty);
    for (final TesterRelease r in testerReleases) {
      expect(r.title, isNotEmpty);
      expect(r.items, isNotEmpty);
    }
  });

  testWidgets('без флага пункта в настройках нет', (WidgetTester tester) async {
    await tester.pumpWidget(_app(const TesterNotesTile()));
    expect(find.byType(ListTile), findsNothing);
  });

  testWidgets('с флагом пункт открывает список нового', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app(const TesterNotesTile(enabled: true)));
    expect(find.text('Что нового — для теста'), findsOneWidget);

    await tester.tap(find.byType(ListTile));
    await tester.pumpAndSettle();

    expect(find.byType(TesterNotesScreen), findsOneWidget);
    expect(find.text(testerReleases.first.title), findsOneWidget);
    expect(find.text(testerReleases.first.items.first), findsOneWidget);
  });
}
