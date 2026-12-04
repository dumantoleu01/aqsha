import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/enums.dart';
import '../../../../core/money/money.dart';
import '../../../../core/theme/app_motion.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/category_breakdown.dart';
import 'breakdown_colors.dart';

/// Сколько крупных категорий в пончике до «Другого».
const int donutTopCount = 4;

/// Пончик: доли топ-4 категорий и «Другое», в центре — сумма периода;
/// справа — легенда с процентами.
class BreakdownDonut extends StatelessWidget {
  const BreakdownDonut({
    super.key,
    required this.breakdown,
    required this.kind,
  });

  final CategoryBreakdown breakdown;
  final EntryType kind;

  static const double _size = 136;
  static const double _ring = 18;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final List<BreakdownSlice> slices = breakdown.slices(donutTopCount);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: <Widget>[
          SizedBox.square(
            dimension: _size,
            child: Stack(
              alignment: Alignment.center,
              children: <Widget>[
                PieChart(
                  PieChartData(
                    sectionsSpace: 2,
                    startDegreeOffset: -90,
                    centerSpaceRadius: _size / 2 - _ring - 2,
                    sections: <PieChartSectionData>[
                      for (final BreakdownSlice s in slices)
                        PieChartSectionData(
                          value: s.minor.toDouble(),
                          color: sliceColor(skin, s),
                          radius: _ring,
                          showTitle: false,
                        ),
                    ],
                  ),
                  duration: AppMotion.of(context, AppMotion.medium),
                ),
                _Center(
                  total: breakdown.totalMinor,
                  label: kind == EntryType.income
                      ? l.chartsCenterIncome
                      : l.chartsCenterExpense,
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                for (final BreakdownSlice s in slices)
                  _LegendRow(
                    color: sliceColor(skin, s),
                    name: _name(l, s, Localizations.localeOf(context)),
                    percent: breakdown.percentOf(s.minor),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String _name(AppLocalizations l, BreakdownSlice s, Locale locale) {
    if (s.isOther) return l.chartsOther;
    final String? name = locale.languageCode == 'kk'
        ? s.category!.nameKk
        : s.category!.nameRu;
    return name ?? l.chartsNoCategory;
  }
}

/// Сумма периода и «расходы» в центре пончика.
class _Center extends StatelessWidget {
  const _Center({required this.total, required this.label});

  final int total;
  final String label;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(BreakdownDonut._ring + 10),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              Money(total).roundedToMajor().format(),
              style: skin.display(
                text.titleMedium!.copyWith(
                  color: skin.ink,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Text(
              label,
              style: text.labelSmall?.copyWith(
                color: skin.muted,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({
    required this.color,
    required this.name,
    required this.percent,
  });

  final Color color;
  final String name;
  final int percent;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TextStyle? style = Theme.of(context).textTheme.bodySmall;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: <Widget>[
          Container(
            width: 9,
            height: 9,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: style?.copyWith(color: skin.ink),
            ),
          ),
          Text(
            '$percent%',
            style: skin.amount(
              style!.copyWith(color: skin.ink, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
