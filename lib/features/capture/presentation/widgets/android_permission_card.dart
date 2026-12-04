import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../l10n/app_localizations.dart';

/// Android: доступ к уведомлениям для автозахвата пушей банков.
class AndroidPermissionCard extends StatelessWidget {
  const AndroidPermissionCard({
    super.key,
    required this.enabled,
    required this.onEnable,
  });

  final bool enabled;
  final VoidCallback onEnable;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(
                enabled ? Icons.check_circle : Icons.notifications_active,
                color: enabled
                    ? context.skin.income
                    : Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Expanded(child: Text(enabled ? l.acEnabled : l.acPermissionHint)),
            ],
          ),
          if (!enabled) ...<Widget>[
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: onEnable,
              icon: const Icon(Icons.notifications),
              label: Text(l.acEnable),
            ),
          ],
          const SizedBox(height: 12),
          Text(l.acBatteryNote, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
