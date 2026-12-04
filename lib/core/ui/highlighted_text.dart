import 'package:flutter/material.dart';

import '../theme/skin_context.dart';

/// Где в [text] встречается [query] (без учёта регистра, все вхождения).
/// Пустой запрос — пусто.
List<TextRange> matchRanges(String text, String query) {
  final String q = query.trim().toLowerCase();
  final String lower = text.toLowerCase();
  // Редкие буквы меняют длину при смене регистра — тогда не подсвечиваем.
  if (q.isEmpty || lower.length != text.length) return const <TextRange>[];
  final List<TextRange> ranges = <TextRange>[];
  int from = lower.indexOf(q);
  while (from >= 0) {
    ranges.add(TextRange(start: from, end: from + q.length));
    from = lower.indexOf(q, from + q.length);
  }
  return ranges;
}

/// Строка в одну линию с подсветкой совпадений [query] фоном акцента —
/// результаты поиска.
class HighlightedText extends StatelessWidget {
  const HighlightedText({
    super.key,
    required this.text,
    required this.query,
    this.style,
  });

  final String text;
  final String query;
  final TextStyle? style;

  /// Непрозрачность подложки совпадения (как `mark` в макете).
  static const double markAlpha = 0.24;

  @override
  Widget build(BuildContext context) {
    final TextStyle mark = TextStyle(
      backgroundColor: context.skin.accent.withValues(alpha: markAlpha),
    );
    final List<TextSpan> parts = <TextSpan>[];
    int at = 0;
    for (final TextRange r in matchRanges(text, query)) {
      if (r.start > at) parts.add(TextSpan(text: text.substring(at, r.start)));
      parts.add(TextSpan(text: r.textInside(text), style: mark));
      at = r.end;
    }
    if (at < text.length) parts.add(TextSpan(text: text.substring(at)));
    return Text.rich(
      TextSpan(children: parts),
      style: style,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
