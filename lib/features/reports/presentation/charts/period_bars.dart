import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/compact_money_label.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/period_range.dart';
import '../../domain/period_series.dart';
import '../period_labels.dart';

/// Столбики «Динамики»: суммы периодов, выбранный — акцентом (идущий — с
/// пунктиром прогноза до конца периода), предыдущий — чуть темнее
/// остальных; пунктир поперёк — среднее. Тап по столбику — выбрать
/// период. Под столбиками — период и сумма кратко.
class PeriodBars extends StatelessWidget {
  const PeriodBars({super.key, required this.series, required this.onSelect});

  final PeriodSeries series;
  final ValueChanged<PeriodRange> onSelect;

  static const double height = 176;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final List<PeriodTotal> points = series.points;
    final int average = series.averageMinor ?? 0;
    final double top = math.max(1, math.max(series.maxMinor, average) * 1.08);
    return Semantics(
      image: true,
      label: AppLocalizations.of(context).chartsBars,
      child: SizedBox(
        height: height,
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints box) {
            final double width = (box.maxWidth / points.length * 0.62).clamp(
              12,
              40,
            );
            return BarChart(
              BarChartData(
                minY: 0,
                maxY: top,
                alignment: BarChartAlignment.spaceAround,
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
                titlesData: _titles(context),
                barTouchData: BarTouchData(
                  handleBuiltInTouches: false,
                  touchCallback: (FlTouchEvent event, BarTouchResponse? r) {
                    final int? i = r?.spot?.touchedBarGroupIndex;
                    if (event is FlTapUpEvent && i != null) {
                      onSelect(points[i].range);
                    }
                  },
                ),
                extraLinesData: ExtraLinesData(
                  horizontalLines: <HorizontalLine>[
                    if (average > 0)
                      HorizontalLine(
                        y: average.toDouble(),
                        color: skin.ink.withValues(alpha: 0.45),
                        strokeWidth: 1.5,
                        dashArray: const <int>[5, 4],
                      ),
                  ],
                ),
                barGroups: <BarChartGroupData>[
                  for (final (int i, PeriodTotal p) in points.indexed)
                    BarChartGroupData(
                      x: i,
                      barRods: <BarChartRodData>[_rod(skin, i, p, width)],
                    ),
                ],
              ),
              duration: AppMotion.of(context, AppMotion.medium),
            );
          },
        ),
      ),
    );
  }

  BarChartRodData _rod(SkinTokens skin, int i, PeriodTotal p, double width) {
    final int last = series.points.length - 1;
    final BorderRadius radius = const BorderRadius.vertical(
      top: Radius.circular(7),
      bottom: Radius.circular(3),
    );
    final double total = p.totalMinor.toDouble();
    final int? forecast = series.forecastMinor;
    if (i == last && forecast != null && forecast > p.totalMinor) {
      return BarChartRodData(
        toY: forecast.toDouble(),
        width: width,
        borderRadius: radius,
        color: skin.accent.withValues(alpha: 0),
        borderSide: BorderSide(
          color: skin.accent.withValues(alpha: 0.7),
          width: 1.5,
        ),
        borderDashArray: const <int>[4, 3],
        rodStackItems: <BarChartRodStackItem>[
          BarChartRodStackItem(0, total, skin.accent),
        ],
      );
    }
    final Color color = switch (last - i) {
      0 => skin.accent,
      1 => skin.muted.withValues(alpha: 0.42),
      _ => skin.muted.withValues(alpha: 0.26),
    };
    return BarChartRodData(
      toY: total,
      width: width,
      borderRadius: radius,
      color: color,
    );
  }

  FlTitlesData _titles(BuildContext context) {
    const AxisTitles none = AxisTitles();
    return FlTitlesData(
      leftTitles: none,
      rightTitles: none,
      topTitles: none,
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 38,
          getTitlesWidget: (double value, TitleMeta meta) => SideTitleWidget(
            meta: meta,
            space: 6,
            child: _BarTitle(
              point: series.points[value.toInt()],
              selected: value.toInt() == series.points.length - 1,
            ),
          ),
        ),
      ),
    );
  }
}

/// «Июль» и «277к» под столбиком; у выбранного — ярче.
class _BarTitle extends StatelessWidget {
  const _BarTitle({required this.point, required this.selected});

  final PeriodTotal point;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final String lang = Localizations.localeOf(context).languageCode;
    final Color color = selected ? skin.ink : skin.muted;
    final FontWeight weight = selected ? FontWeight.w800 : FontWeight.w600;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          barLabel(point.range, lang),
          style: text.labelSmall?.copyWith(color: color, fontWeight: weight),
        ),
        Text(
          compactMoneyLabel(AppLocalizations.of(context), point.totalMinor),
          style: skin.amount(
            text.labelSmall!.copyWith(
              color: color,
              fontWeight: weight,
              fontSize: 10,
            ),
          ),
        ),
      ],
    );
  }
}
