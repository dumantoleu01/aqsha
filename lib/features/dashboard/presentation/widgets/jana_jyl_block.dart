import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../core/ui/live_amount.dart';
import '../../../../core/ui/pace_pill.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/garland.dart';
import '../../domain/month_overview.dart';
import 'garland_view.dart';
import 'pace_axis_labels.dart';

/// Фирменный блок «Жаңа жыл»: «Декабрь · потрачено», сумма, на цифрах
/// которой копится снег (тап — стряхнуть), плашка темпа и гирлянда дней
/// вместо линии темпа.
class JanaJylBlock extends StatelessWidget {
  const JanaJylBlock({super.key, required this.overview});

  final MonthOverview overview;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final int? delta = overview.pace.deltaMinor;
    final DateTime today = overview.today;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          l.dashSpentInMonth(monthTitle(today, lang)),
          style: text.labelLarge?.copyWith(
            color: skin.muted,
            fontWeight: FontWeight.w600,
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              // Место под снежную шапку над цифрами.
              padding: const EdgeInsets.only(top: 12),
              child: LiveAmount(
                Money(overview.spentMinor).format(),
                snow: true,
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
            ),
          ),
        ),
        if (delta != null) ...<Widget>[
          const SizedBox(height: 6),
          Align(
            alignment: Alignment.centerLeft,
            child: PacePill(deltaMinor: delta),
          ),
        ],
        const SizedBox(height: 10),
        GarlandView(
          bulbs: garlandBulbs(
            overview.daily,
            targetMinor: overview.pace.targetMinor,
          ),
        ),
        const SizedBox(height: 4),
        PaceAxisLabels(
          start: shortDayMonth(DateTime(today.year, today.month), lang),
          today: l.dashTodayMark,
          end: shortDayMonth(
            DateTime(today.year, today.month, overview.daily.daysInMonth),
            lang,
          ),
          todayFraction: overview.daily.today / overview.daily.daysInMonth,
        ),
      ],
    );
  }
}
