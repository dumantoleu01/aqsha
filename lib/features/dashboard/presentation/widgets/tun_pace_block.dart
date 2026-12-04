import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/month_overview.dart';
import 'pace_chart.dart';

/// Фирменный блок «Түн»: «Декабрь · потрачено», крупная сумма, плашка
/// «на N ₸ меньше/больше темпа» и график темпа месяца.
class TunPaceBlock extends StatelessWidget {
  const TunPaceBlock({super.key, required this.overview});

  final MonthOverview overview;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final int? delta = overview.pace.deltaMinor;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          l.dashSpentInMonth(monthTitle(overview.today, lang)),
          style: text.labelLarge?.copyWith(
            color: skin.muted,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          Money(overview.spentMinor).format(),
          style: skin.display(
            text.displaySmall!.copyWith(
              fontSize: 40,
              fontWeight: FontWeight.w800,
              letterSpacing: -1.2,
              height: 1.15,
              color: skin.ink,
            ),
          ),
        ),
        if (delta != null) ...<Widget>[
          const SizedBox(height: 6),
          _PacePill(deltaMinor: delta),
        ],
        const SizedBox(height: 12),
        PaceChart(pace: overview.pace, today: overview.today),
      ],
    );
  }
}

/// «▼ на N ₸ меньше темпа» цветом дохода или «▲ на N ₸ больше темпа»
/// цветом ошибки. Треугольник — значком: глифа «▼» нет во многих шрифтах.
class _PacePill extends StatelessWidget {
  const _PacePill({required this.deltaMinor});

  /// Траты минус темп на сегодня.
  final int deltaMinor;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final bool below = deltaMinor <= 0;
    final Color color = below ? skin.income : skin.error;
    final String amount = Money(deltaMinor.abs()).roundedToMajor().format();
    return Container(
      padding: const EdgeInsets.fromLTRB(2, 3, 10, 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            below ? Icons.arrow_drop_down_rounded : Icons.arrow_drop_up_rounded,
            color: color,
            size: 22,
          ),
          Flexible(
            child: Text(
              below ? l.dashPaceBelow(amount) : l.dashPaceAbove(amount),
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
