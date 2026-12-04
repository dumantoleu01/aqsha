import 'package:flutter/material.dart';

import '../../../../core/enums.dart';
import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/period_comparison.dart';
import '../../domain/period_range.dart';
import '../period_labels.dart';

/// Шапка «Динамики»: сумма за сравниваемые дни, «за 1–17 декабря»,
/// плашка «▲ на 18% больше, чем в предыдущем месяце» и «те же дни:
/// 1–17 ноября — 158 000 ₸».
class ComparisonHeader extends StatelessWidget {
  const ComparisonHeader({
    super.key,
    required this.comparison,
    required this.kind,
    required this.type,
    required this.today,
  });

  final PeriodComparison comparison;
  final EntryType kind;
  final PeriodType type;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final String lang = Localizations.localeOf(context).languageCode;
    final TextStyle? muted = text.labelMedium?.copyWith(
      color: skin.muted,
      fontWeight: FontWeight.w600,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          Money(comparison.currentMinor).format(),
          style: skin.display(
            text.headlineMedium!.copyWith(
              color: skin.ink,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.6,
            ),
          ),
        ),
        Text(
          l.chartsForRange(
            dayRangeLabel(comparison.current, lang, today: today),
          ),
          style: muted,
        ),
        if (comparison.percent != null) ...<Widget>[
          const SizedBox(height: 8),
          _TrendBadge(comparison: comparison, kind: kind, type: type),
        ],
        const SizedBox(height: 6),
        Text(
          l.chartsSameDays(
            dayRangeLabel(comparison.previous, lang, today: today),
            Money(comparison.previousMinor).format(),
          ),
          style: muted,
        ),
      ],
    );
  }
}

/// «▲ на 18% больше, чем в предыдущем месяце»: рост расходов и падение
/// доходов — цветом ошибки, наоборот — цветом дохода.
class _TrendBadge extends StatelessWidget {
  const _TrendBadge({
    required this.comparison,
    required this.kind,
    required this.type,
  });

  final PeriodComparison comparison;
  final EntryType kind;
  final PeriodType type;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final String previous = previousPeriodLabel(l, type);
    final String percent = '${comparison.percent}';
    final (
      String label,
      IconData? icon,
      Color color,
    ) = switch (comparison.trend) {
      ComparisonTrend.more => (
        l.chartsCompareMore(percent, previous),
        Icons.arrow_drop_up_rounded,
        kind == EntryType.income ? skin.income : skin.error,
      ),
      ComparisonTrend.less => (
        l.chartsCompareLess(percent, previous),
        Icons.arrow_drop_down_rounded,
        kind == EntryType.income ? skin.error : skin.income,
      ),
      ComparisonTrend.same => (l.chartsCompareSame(previous), null, skin.muted),
    };
    return Container(
      padding: EdgeInsets.fromLTRB(icon == null ? 10 : 2, 3, 10, 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (icon != null) Icon(icon, color: color, size: 22),
          Flexible(
            child: Text(
              label,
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
