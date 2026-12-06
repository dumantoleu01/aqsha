import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../core/ui/live_amount.dart';
import '../../../../core/ui/pace_pill.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../festive/domain/independence_years.dart';
import '../../../festive/presentation/widgets/person_of_day_card.dart';
import '../../../festive/presentation/widgets/shanyrak_ring.dart';
import '../../domain/month_overview.dart';

/// Фирменный блок «Тәуелсіздік»: «Декабрь · потрачено» и метка «35 жыл»,
/// шаңырақ-кольцо месяца рядом с «живой» суммой и плашкой темпа, ниже —
/// «Личность дня» с банкноты 1993 года.
class TauelsizdikBlock extends StatelessWidget {
  const TauelsizdikBlock({super.key, required this.overview});

  final MonthOverview overview;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final int? delta = overview.pace.deltaMinor;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                l.dashSpentInMonth(monthTitle(overview.today, lang)),
                style: text.labelLarge?.copyWith(
                  color: skin.muted,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            _YearsBadge(years: independenceYears(overview.today)),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: <Widget>[
            ShanyrakRing(share: _share()),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: LiveAmount(
                      Money(overview.spentMinor).format(),
                      style: skin.display(
                        text.displaySmall!.copyWith(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -1,
                          height: 1.15,
                          color: skin.ink,
                        ),
                      ),
                    ),
                  ),
                  if (delta != null) ...<Widget>[
                    const SizedBox(height: 6),
                    PacePill(deltaMinor: delta),
                  ],
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        PersonOfDayCard(date: overview.today),
      ],
    );
  }

  /// Доля трат от цели темпа; без цели — доля прошедших дней месяца.
  double _share() {
    final int? target = overview.pace.targetMinor;
    if (target != null && target > 0) return overview.spentMinor / target;
    return overview.daily.today / overview.daily.daysInMonth;
  }
}

/// «35 жыл»: рамка — золотом украшения, текст — акцентом (золото на белом
/// для текста слишком бледное).
class _YearsBadge extends StatelessWidget {
  const _YearsBadge({required this.years});

  final int years;

  @override
  Widget build(BuildContext context) {
    final SkinTokens t = context.skin;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: t.ornament, width: 1.5),
      ),
      child: Text(
        AppLocalizations.of(context).independenceYears(years),
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: t.accent,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
