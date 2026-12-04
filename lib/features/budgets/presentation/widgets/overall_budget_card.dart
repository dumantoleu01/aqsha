import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/pace_pill.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dashboard/presentation/widgets/allowance_ring.dart';
import '../../domain/month_budget_status.dart';

/// Общий бюджет месяца: кольцо «62 % потрачено» с риской темпа, «Осталось
/// до конца месяца», «из N ₸», «≈ M ₸ в день» и плашка темпа. Не задан —
/// приглашение задать. Тап — форма общего бюджета.
class OverallBudgetCard extends StatelessWidget {
  const OverallBudgetCard({
    super.key,
    required this.status,
    required this.onTap,
  });

  final MonthBudgetStatus? status;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final MonthBudgetStatus? s = status;
    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: s == null ? const _Invite() : _Status(status: s),
        ),
      ),
    );
  }
}

class _Status extends StatelessWidget {
  const _Status({required this.status});

  final MonthBudgetStatus status;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final TextStyle? muted = text.labelMedium?.copyWith(
      color: skin.muted,
      fontWeight: FontWeight.w600,
    );
    final bool over = status.isOver;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            AllowanceRing(
              share: status.share,
              size: 92,
              stroke: 10,
              color: over ? skin.error : skin.accent,
              marker: status.paceShare,
              child: _RingCenter(percent: status.percentSpent, style: muted),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(over ? l.dashOverLimit : l.budOverallLeft, style: muted),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      Money(status.remainingMinor.abs()).format(),
                      maxLines: 1,
                      style: skin.display(
                        text.headlineSmall!.copyWith(
                          color: over ? skin.error : skin.ink,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  Text(
                    l.dashOfAmount(Money(status.limitMinor).format()),
                    style: muted,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    l.dashPerDay(
                      Money(status.perDayMinor).roundedToMajor().format(),
                    ),
                    style: text.labelLarge?.copyWith(
                      color: skin.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        PacePill(deltaMinor: status.paceDeltaMinor),
      ],
    );
  }
}

/// «62%» и «потрачено» в кольце.
class _RingCenter extends StatelessWidget {
  const _RingCenter({required this.percent, required this.style});

  final int percent;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            '$percent%',
            style: skin.display(
              Theme.of(context).textTheme.titleLarge!.copyWith(
                color: skin.ink,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Text(AppLocalizations.of(context).budSpentShort, style: style),
        ],
      ),
    );
  }
}

/// Общего бюджета нет: зачем он и кнопка «Задать».
class _Invite extends StatelessWidget {
  const _Invite();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    return Row(
      children: <Widget>[
        Icon(Icons.donut_large_rounded, color: skin.accent, size: 36),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l.budOverallEmpty,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: skin.muted),
              ),
              const SizedBox(height: 6),
              Text(
                l.budOverallSet,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: skin.accent,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
