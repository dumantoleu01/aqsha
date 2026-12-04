import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../l10n/app_localizations.dart';

/// Пояснение перед системным запросом уведомлений: зачем и когда придут
/// пуши. `true` — «Разрешить».
Future<bool> showNotificationsDialog(BuildContext context) async {
  final AppLocalizations l = AppLocalizations.of(context);
  final bool? allow = await showDialog<bool>(
    context: context,
    builder: (BuildContext ctx) => AlertDialog(
      icon: Icon(
        Icons.notifications_active_outlined,
        color: context.skin.accent,
      ),
      title: Text(l.payNotifTitle),
      content: Text(l.payNotifBody),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: Text(l.payNotifLater),
        ),
        FilledButton(
          onPressed: () => Navigator.of(ctx).pop(true),
          child: Text(l.payNotifAllow),
        ),
      ],
    ),
  );
  return allow ?? false;
}
