import 'package:flutter/material.dart';

import '../domain/tester_release.dart';
import '../domain/tester_releases.dart';

/// «Что нового — для теста»: короткий список по сборкам, новая сверху.
/// Только в сборке для тестировщика, текст — по-русски и без перевода.
class TesterNotesScreen extends StatelessWidget {
  const TesterNotesScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Что нового — для теста')),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
      children: <Widget>[
        for (final TesterRelease r in testerReleases) _ReleaseBlock(r),
      ],
    ),
  );
}

class _ReleaseBlock extends StatelessWidget {
  const _ReleaseBlock(this.release);

  final TesterRelease release;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(release.title, style: text.titleMedium),
          const SizedBox(height: 8),
          for (final (int i, String item) in release.items.indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(width: 24, child: Text('${i + 1}.')),
                  Expanded(child: Text(item, style: text.bodyMedium)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
