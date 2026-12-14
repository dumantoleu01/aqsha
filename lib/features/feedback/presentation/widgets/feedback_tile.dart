import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../l10n/app_localizations.dart';

/// Пункт настроек «Обратная связь».
class FeedbackTile extends StatelessWidget {
  const FeedbackTile({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return ListTile(
      leading: const Icon(Icons.forum_outlined),
      title: Text(l.fbTitle),
      subtitle: Text(l.fbTileHint),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => context.push(AppRoutes.feedback),
    );
  }
}
