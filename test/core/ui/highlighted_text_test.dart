import 'package:aqsha/core/ui/highlighted_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('совпадения без учёта регистра, все вхождения', () {
    expect(matchRanges('Такси до работы, такси домой', 'ТАКСИ'), <TextRange>[
      const TextRange(start: 0, end: 5),
      const TextRange(start: 17, end: 22),
    ]);
  });

  test('пустой запрос или нет совпадений — пусто', () {
    expect(matchRanges('MAGNUM', '  '), isEmpty);
    expect(matchRanges('MAGNUM', 'small'), isEmpty);
  });

  testWidgets('совпадение выделено фоном акцента', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: HighlightedText(text: 'такси домой', query: 'такси'),
      ),
    );
    final RichText rich = tester.widget<RichText>(find.byType(RichText).first);
    final List<TextSpan> parts = <TextSpan>[];
    rich.text.visitChildren((InlineSpan span) {
      if (span is TextSpan && span.text != null) parts.add(span);
      return true;
    });
    expect(parts.map((TextSpan s) => s.text), <String>['такси', ' домой']);
    expect(parts.first.style?.backgroundColor, isNotNull);
    expect(parts.last.style?.backgroundColor, isNull);
  });
}
