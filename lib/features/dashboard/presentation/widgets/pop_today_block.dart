import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/month_overview.dart';
import '../../domain/today_allowance.dart';
import 'allowance_ring.dart';
import 'category_bubbles.dart';

/// Фирменный блок «Pop»: «Можно потратить сегодня» в кольце, «из N ₸» и
/// пузыри категорий, залитые по лимиту.
class PopTodayBlock extends StatelessWidget {
  const PopTodayBlock({super.key, required this.overview});

  final MonthOverview overview;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final TodayAllowance a = overview.allowance;
    final TextStyle? muted = text.labelLarge?.copyWith(
      color: skin.muted,
      fontWeight: FontWeight.w600,
    );
    return Column(
      children: <Widget>[
        Text(l.dashCanSpendToday, style: muted, textAlign: TextAlign.center),
        const SizedBox(height: 6),
        AllowanceRing(
          share: a.share,
          child: _RingCenter(allowance: a, labelStyle: muted),
        ),
        if (a.source == AllowanceSource.none)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              l.dashAllowanceNoBase,
              style: muted,
              textAlign: TextAlign.center,
            ),
          ),
        if (overview.fills.isNotEmpty) ...<Widget>[
          const SizedBox(height: 18),
          CategoryBubbles(fills: overview.fills),
        ],
      ],
    );
  }
}

/// В кольце: сколько ещё можно сегодня (перерасход — цветом ошибки) и
/// «из N ₸».
class _RingCenter extends StatelessWidget {
  const _RingCenter({required this.allowance, required this.labelStyle});

  final TodayAllowance allowance;
  final TextStyle? labelStyle;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final String daily = Money(allowance.dailyMinor).roundedToMajor().format();
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        FittedBox(
          child: Text(
            Money(allowance.leftMinor).roundedToMajor().format(),
            style: skin.display(
              Theme.of(context).textTheme.headlineLarge!.copyWith(
                fontSize: 32,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.6,
                color: allowance.isOver ? skin.error : skin.ink,
              ),
            ),
          ),
        ),
        Text(l.dashOfAmount(daily), style: labelStyle),
      ],
    );
  }
}
