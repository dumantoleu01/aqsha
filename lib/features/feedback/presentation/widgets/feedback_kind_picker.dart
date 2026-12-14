import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/feedback_kind.dart';

/// Ошибка · Идея · Другое. Без [onChanged] — только показывает выбор.
class FeedbackKindPicker extends StatelessWidget {
  const FeedbackKindPicker({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final FeedbackKind selected;
  final ValueChanged<FeedbackKind>? onChanged;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final ValueChanged<FeedbackKind>? pick = onChanged;
    return SegmentedButton<FeedbackKind>(
      showSelectedIcon: false,
      segments: <ButtonSegment<FeedbackKind>>[
        ButtonSegment<FeedbackKind>(
          value: FeedbackKind.bug,
          icon: const Icon(Icons.bug_report_outlined),
          label: Text(l.fbKindBug),
        ),
        ButtonSegment<FeedbackKind>(
          value: FeedbackKind.idea,
          icon: const Icon(Icons.lightbulb_outline),
          label: Text(l.fbKindIdea),
        ),
        ButtonSegment<FeedbackKind>(
          value: FeedbackKind.other,
          icon: const Icon(Icons.chat_bubble_outline),
          label: Text(l.fbKindOther),
        ),
      ],
      selected: <FeedbackKind>{selected},
      onSelectionChanged: pick == null
          ? null
          : (Set<FeedbackKind> kinds) => pick(kinds.single),
    );
  }
}
