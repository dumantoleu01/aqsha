import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/scene/scene_kind.dart';
import '../../../../core/ui/live_amount.dart';
import '../../../../core/ui/pace_pill.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/month_overview.dart';
import 'pace_chart.dart';

/// Фирменный блок «Түн»: «Декабрь · потрачено», крупная сумма, плашка
/// «на N ₸ меньше/больше темпа» и график темпа месяца.
class TunPaceBlock extends StatelessWidget {
  const TunPaceBlock({super.key, required this.overview, this.live = false});

  final MonthOverview overview;

  /// Сумма «живая»: прокручивается при смене, в снежной сцене на ней
  /// копится снег. Только у новых стилей — старые не меняются.
  final bool live;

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
        _amount(
          Money(overview.spentMinor).format(),
          skin.display(
            text.displaySmall!.copyWith(
              fontSize: 40,
              fontWeight: FontWeight.w800,
              letterSpacing: -1.2,
              height: 1.15,
              color: skin.ink,
            ),
          ),
          snow: SceneKind.of(skin.skin) == SceneKind.snow,
        ),
        if (delta != null) ...<Widget>[
          const SizedBox(height: 6),
          PacePill(deltaMinor: delta),
        ],
        const SizedBox(height: 12),
        PaceChart(pace: overview.pace, today: overview.today),
      ],
    );
  }

  Widget _amount(String value, TextStyle style, {required bool snow}) {
    if (!live) return Text(value, style: style);
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      // Место под снежную шапку над цифрами.
      child: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: LiveAmount(value, style: style, snow: snow),
      ),
    );
  }
}
