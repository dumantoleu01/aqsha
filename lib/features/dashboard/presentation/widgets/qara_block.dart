import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/money/money.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../core/ui/live_amount.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/month_overview.dart';
import 'pace_chart.dart';

/// Фирменный блок «Қара» (как у OKX): «Декабрь · потрачено», крупная
/// «живая» сумма, сплошная плашка «−12 % к темпу», лаймовый график темпа и
/// кнопка-«таблетка» «Записать трату».
class QaraBlock extends StatelessWidget {
  const QaraBlock({super.key, required this.overview});

  final MonthOverview overview;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final int? percent = overview.pace.deltaPercent;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          l.dashSpentInMonth(monthTitle(overview.today, lang)),
          style: text.labelLarge?.copyWith(
            color: skin.muted,
            fontWeight: FontWeight.w600,
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: LiveAmount(
              Money(overview.spentMinor).format(),
              style: skin.display(
                text.displaySmall!.copyWith(
                  fontSize: 44,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.6,
                  height: 1.15,
                  color: skin.ink,
                ),
              ),
            ),
          ),
        ),
        if (percent != null) ...<Widget>[
          const SizedBox(height: 6),
          Align(
            alignment: Alignment.centerLeft,
            child: QaraPercentPill(percent: percent),
          ),
        ],
        const SizedBox(height: 12),
        PaceChart(pace: overview.pace, today: overview.today, height: 84),
        const SizedBox(height: 14),
        FilledButton(
          onPressed: () => context.push(AppRoutes.newEntry),
          child: Text(l.qaraAddExpense),
        ),
      ],
    );
  }
}

/// Сплошная плашка процента к темпу: медленнее темпа — цветом дохода,
/// быстрее — цветом ошибки; текст — цветом фона (чёрный на ярком).
class QaraPercentPill extends StatelessWidget {
  const QaraPercentPill({super.key, required this.percent});

  /// Траты против темпа на сегодня, %.
  final int percent;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final String sign = percent > 0 ? '+' : (percent < 0 ? '−' : '');
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: percent <= 0 ? skin.income : skin.error,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        AppLocalizations.of(
          context,
        ).qaraPacePercent('$sign${percent.abs()} %'),
        style: skin.amount(
          Theme.of(context).textTheme.labelLarge!.copyWith(
            color: skin.bg,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}
