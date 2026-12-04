import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../theme/skin_context.dart';

/// Низ формы счёта или категории: «В архив» с пояснением или, у архивного,
/// пометка «в архиве» и «Восстановить».
class ArchiveActions extends StatelessWidget {
  const ArchiveActions({
    super.key,
    required this.isArchived,
    required this.archiveHint,
    required this.archivedNote,
    required this.onArchive,
    required this.onRestore,
  });

  final bool isArchived;

  /// Что будет после архивации.
  final String archiveHint;

  /// Пометка для уже архивного.
  final String archivedNote;
  final VoidCallback onArchive;
  final VoidCallback onRestore;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final TextStyle? hint = Theme.of(
      context,
    ).textTheme.bodySmall?.copyWith(color: context.skin.muted);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        OutlinedButton.icon(
          onPressed: isArchived ? onRestore : onArchive,
          icon: Icon(
            isArchived ? Icons.unarchive_outlined : Icons.archive_outlined,
          ),
          label: Text(isArchived ? l.restore : l.archive),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
          child: Text(
            isArchived ? archivedNote : archiveHint,
            textAlign: TextAlign.center,
            style: hint,
          ),
        ),
      ],
    );
  }
}
