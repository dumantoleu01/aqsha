import 'package:flutter/material.dart';

import '../../../../core/enums.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../l10n/app_localizations.dart';
import '../payment_labels.dart';

/// Когда напомнить: не напоминать, в день, за 1 или 3 дня (в 10:00).
/// `null` — закрыли без выбора.
Future<PaymentReminder?> showReminderSheet(
  BuildContext context,
  PaymentReminder current,
) {
  final AppLocalizations l = AppLocalizations.of(context);
  return showModalBottomSheet<PaymentReminder>(
    context: context,
    showDragHandle: true,
    builder: (BuildContext ctx) => SafeArea(
      child: RadioGroup<PaymentReminder>(
        groupValue: current,
        onChanged: (PaymentReminder? r) => Navigator.of(ctx).pop(r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
              child: Text(
                l.payReminder,
                style: Theme.of(ctx).textTheme.titleMedium,
              ),
            ),
            for (final PaymentReminder r in PaymentReminder.values)
              RadioListTile<PaymentReminder>(
                value: r,
                title: Text(reminderLabel(l, r)),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
              child: Text(
                l.payReminderHint,
                style: Theme.of(
                  ctx,
                ).textTheme.bodySmall?.copyWith(color: ctx.skin.muted),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
