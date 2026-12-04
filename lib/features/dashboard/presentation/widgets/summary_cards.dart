import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/period_summary.dart';

/// Доходы и расходы периода двумя карточками.
class PeriodTotals extends StatelessWidget {
  const PeriodTotals({super.key, required this.summary});

  final PeriodSummary summary;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    return Row(
      children: <Widget>[
        Expanded(
          child: _TotalCard(
            label: l.dashIncome,
            amount: summary.income,
            color: skin.income,
            icon: Icons.north_east,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _TotalCard(
            label: l.dashExpense,
            amount: summary.expense,
            color: skin.expense,
            icon: Icons.south_west,
          ),
        ),
      ],
    );
  }
}

/// Общий баланс крупно на подложке акцента — «Классика».
class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key, required this.label, required this.balance});

  final String label;
  final Money balance;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Card(
      color: scheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: scheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              balance.format(),
              style: context.skin.display(
                Theme.of(context).textTheme.headlineMedium!.copyWith(
                  color: scheme.onPrimaryContainer,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Баланс одной строкой — в новых стилях главная цифра в фирменном блоке.
class BalanceRow extends StatelessWidget {
  const BalanceRow({super.key, required this.label, required this.balance});

  final String label;
  final Money balance;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Text(
                label,
                style: text.labelLarge?.copyWith(color: skin.muted),
              ),
            ),
            Text(
              balance.format(),
              style: skin.amount(
                text.titleMedium!.copyWith(
                  color: skin.ink,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TotalCard extends StatelessWidget {
  const _TotalCard({
    required this.label,
    required this.amount,
    required this.color,
    required this.icon,
  });

  final String label;
  final Money amount;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(icon, color: color, size: 18),
                const SizedBox(width: 6),
                Text(label, style: Theme.of(context).textTheme.labelMedium),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              amount.format(),
              style: context.skin.amount(
                Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
