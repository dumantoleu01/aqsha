import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../l10n/app_localizations.dart';

/// После отправки: «Спасибо!» и возврат в настройки. [withReply] — человек
/// оставил контакт, обещаем ответить туда.
class FeedbackSentView extends StatelessWidget {
  const FeedbackSentView({super.key, required this.withReply});

  final bool withReply;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final TextStyle? muted = theme.textTheme.bodyMedium?.copyWith(
      color: context.skin.muted,
    );
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              Icons.mark_email_read_outlined,
              size: 56,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(height: 16),
            Text(l.fbThanksTitle, style: theme.textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(l.fbThanksBody, style: muted, textAlign: TextAlign.center),
            if (withReply) ...<Widget>[
              const SizedBox(height: 4),
              Text(l.fbThanksReply, style: muted, textAlign: TextAlign.center),
            ],
            const SizedBox(height: 24),
            FilledButton(onPressed: () => context.pop(), child: Text(l.fbDone)),
          ],
        ),
      ),
    );
  }
}
