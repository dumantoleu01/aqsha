import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/share_bar.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/payments_overview.dart';

/// «Осталось оплатить в этом месяце» крупно, полоса оплаченного и
/// «оплачено 1 из 5 · всего 124 830 ₸».
class PaymentsSummaryCard extends StatelessWidget {
  const PaymentsSummaryCard({super.key, required this.overview});

  final PaymentsOverview overview;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final TextStyle? muted = text.labelMedium?.copyWith(
      color: skin.muted,
      fontWeight: FontWeight.w600,
    );
    final int total = overview.monthTotalMinor;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(l.payLeftThisMonth, style: muted),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                Money(overview.monthLeftMinor).format(),
                style: skin.display(
                  text.headlineMedium!.copyWith(
                    color: skin.ink,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            ShareBar(
              share: total == 0 ? 0 : 1 - overview.monthLeftMinor / total,
              color: skin.income,
            ),
            const SizedBox(height: 6),
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    l.payPaidOfCount(
                      overview.monthPaidCount,
                      overview.monthDueCount,
                    ),
                    style: muted,
                  ),
                ),
                Text(l.payTotalMonth(Money(total).format()), style: muted),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
