import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/ledger_month.dart';

/// Итоги месяца (или года) в одной карточке: Расходы · Доходы · Баланс
/// (без переводов).
class MonthTotalsCard extends StatelessWidget {
  const MonthTotalsCard({
    super.key,
    required this.totals,
    this.margin = const EdgeInsets.fromLTRB(16, 4, 16, 2),
  });

  final MonthTotals totals;
  final EdgeInsetsGeometry margin;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    return Card(
      margin: margin,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: IntrinsicHeight(
          child: Row(
            children: <Widget>[
              _Total(
                label: l.dashExpense,
                value: Money(totals.expenseMinor).format(),
                color: skin.ink,
              ),
              VerticalDivider(width: 1, color: skin.line),
              _Total(
                label: l.dashIncome,
                value: Money(totals.incomeMinor).format(),
                color: skin.income,
              ),
              VerticalDivider(width: 1, color: skin.line),
              _Total(
                label: l.txBalance,
                value: Money(totals.balanceMinor).formatSigned(),
                color: totals.balanceMinor < 0 ? skin.error : skin.ink,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Total extends StatelessWidget {
  const _Total({required this.label, required this.value, required this.color});

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              label,
              style: text.labelSmall?.copyWith(
                color: skin.muted,
                fontWeight: FontWeight.w600,
              ),
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                maxLines: 1,
                style: skin.display(
                  text.titleSmall!.copyWith(
                    color: color,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
