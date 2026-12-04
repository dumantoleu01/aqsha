import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/payment_mark.dart';

/// Отмечает платёж ([mark] — «Оплатить» или «Это она») и показывает
/// «Оплачено: Интернет · Отменить»; «Отменить» вызывает [undo].
Future<void> markPaidWithUndo(
  BuildContext context, {
  required String name,
  required Future<PaymentMark?> Function() mark,
  required Future<void> Function(PaymentMark mark) undo,
}) async {
  final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
  final AppLocalizations l = AppLocalizations.of(context);
  final PaymentMark? done = await mark();
  if (done == null) return;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(l.payPaidToast(name)),
        action: SnackBarAction(label: l.undo, onPressed: () => undo(done)),
      ),
    );
}
