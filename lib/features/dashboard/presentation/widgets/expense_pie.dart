import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/category_visuals.dart';
import '../../domain/category_spending.dart';
import '../../domain/period_summary.dart';

/// Пирог расходов по категориям и легенда под ним.
class ExpensePie extends StatelessWidget {
  const ExpensePie({super.key, required this.summary, required this.lang});

  final PeriodSummary summary;
  final String lang;

  /// Цвет категории в стиле; без своего цвета — цвет палитры по порядку.
  Color _colorFor(SkinTokens skin, CategorySpending c, int index) {
    final int byOrder =
        CategoryVisuals.colors[index % CategoryVisuals.colors.length];
    return skin.categoryColor(
      c.colorValue ?? byOrder,
      fallback: Color(byOrder),
    );
  }

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final int total = summary.expenseMinor;
    final List<CategorySpending> items = summary.expenseByCategory;
    return Column(
      children: <Widget>[
        SizedBox(
          height: 200,
          child: PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 48,
              sections: <PieChartSectionData>[
                for (int i = 0; i < items.length; i++)
                  PieChartSectionData(
                    value: items[i].totalMinor.toDouble(),
                    color: _colorFor(skin, items[i], i),
                    radius: 52,
                    showTitle: false,
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        for (int i = 0; i < items.length; i++)
          _LegendRow(
            color: _colorFor(skin, items[i], i),
            name: items[i].name(lang),
            amount: items[i].total,
            percent: total == 0 ? 0 : items[i].totalMinor / total * 100,
          ),
      ],
    );
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({
    required this.color,
    required this.name,
    required this.amount,
    required this.percent,
  });

  final Color color;
  final String name;
  final Money amount;
  final double percent;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: <Widget>[
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(name)),
          Text(
            '${percent.toStringAsFixed(0)}%  ',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          Text(
            amount.format(),
            style: context.skin.amount(
              const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
