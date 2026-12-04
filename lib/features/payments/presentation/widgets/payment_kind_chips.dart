import 'package:flutter/material.dart';

import '../../../../core/enums.dart';
import '../../../../l10n/app_localizations.dart';
import '../payment_labels.dart';

/// Вид платежа чипами: рассрочка, кредит, подписка, коммуналка, другое.
class PaymentKindChips extends StatelessWidget {
  const PaymentKindChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final PaymentKind selected;
  final ValueChanged<PaymentKind> onSelected;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: <Widget>[
        for (final PaymentKind k in PaymentKind.values)
          ChoiceChip(
            selected: k == selected,
            showCheckmark: false,
            label: Text(paymentKindLabel(l, k)),
            onSelected: (_) => onSelected(k),
          ),
      ],
    );
  }
}
