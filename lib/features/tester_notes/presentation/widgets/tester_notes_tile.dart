import 'package:flutter/material.dart';

import '../../domain/tester_release.dart';
import '../tester_notes_screen.dart';

/// Пункт настроек «Что нового — для теста». Без флага сборки — пусто.
/// Страница открывается без маршрута go_router: её легко убрать целиком.
class TesterNotesTile extends StatelessWidget {
  const TesterNotesTile({super.key, this.enabled = kTesterBuild});

  final bool enabled;

  @override
  Widget build(BuildContext context) {
    if (!enabled) return const SizedBox.shrink();
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        ListTile(
          leading: const Icon(Icons.science_outlined),
          title: const Text('Что нового — для теста'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const TesterNotesScreen()),
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }
}
