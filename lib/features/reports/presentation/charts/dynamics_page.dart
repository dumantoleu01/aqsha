import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/compact_money_label.dart';
import '../../../../core/ui/form_rows.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/charts_report.dart';
import '../../domain/period_comparison.dart';
import '../cubit/charts_cubit.dart';
import '../cubit/charts_state.dart';
import 'category_change_row.dart';
import 'comparison_header.dart';
import 'period_bars.dart';

/// Страница «Динамика»: сравнение с предыдущим периодом за те же дни,
/// столбики по периодам со средним и прогнозом и «Что изменилось» по
/// категориям.
class DynamicsPage extends StatelessWidget {
  const DynamicsPage({super.key, required this.state});

  final ChartsState state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final ChartsReport? report = state.report;
    if (report == null) return const SizedBox.shrink();
    final List<CategoryChange> changes = report.comparison.changes;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: <Widget>[
        ComparisonHeader(
          comparison: report.comparison,
          kind: state.kind,
          type: state.periodType,
          today: state.today,
        ),
        const SizedBox(height: 14),
        PeriodBars(
          series: report.series,
          onSelect: context.read<ChartsCubit>().select,
        ),
        _Legend(
          averageMinor: report.series.averageMinor,
          forecastMinor: report.series.forecastMinor,
        ),
        if (changes.isNotEmpty) ...<Widget>[
          FormSectionLabel(l.chartsChanges),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: <Widget>[
                for (final (int i, CategoryChange c)
                    in changes.indexed) ...<Widget>[
                  if (i > 0) const Divider(indent: 58, endIndent: 12),
                  CategoryChangeRow(change: c, kind: state.kind),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// «‒ ‒ среднее 277к   ⬚ прогноз ≈ 340к».
class _Legend extends StatelessWidget {
  const _Legend({required this.averageMinor, required this.forecastMinor});

  final int? averageMinor;
  final int? forecastMinor;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final TextStyle? style = Theme.of(context).textTheme.labelSmall?.copyWith(
      color: skin.muted,
      fontWeight: FontWeight.w600,
    );
    final int? average = averageMinor;
    final int? forecast = forecastMinor;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Wrap(
        spacing: 14,
        runSpacing: 4,
        children: <Widget>[
          if (average != null && average > 0)
            _LegendItem(
              mark: _Dash(color: skin.ink.withValues(alpha: 0.45)),
              text: l.chartsAverage(compactMoneyLabel(l, average)),
              style: style,
            ),
          if (forecast != null)
            _LegendItem(
              mark: _Dash(color: skin.accent, box: true),
              text: l.chartsForecast(compactMoneyLabel(l, forecast)),
              style: style,
            ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.mark, required this.text, this.style});

  final Widget mark;
  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: <Widget>[
      mark,
      const SizedBox(width: 6),
      Text(text, style: style),
    ],
  );
}

/// Пунктир среднего или пунктирный квадратик прогноза.
class _Dash extends StatelessWidget {
  const _Dash({required this.color, this.box = false});

  final Color color;
  final bool box;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: box ? 10 : 16,
    height: 10,
    child: CustomPaint(
      painter: _DashPainter(color: color, box: box),
    ),
  );
}

class _DashPainter extends CustomPainter {
  _DashPainter({required this.color, required this.box});

  final Color color;
  final bool box;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    if (box) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          (Offset.zero & size).deflate(1),
          const Radius.circular(3),
        ),
        paint,
      );
      return;
    }
    final double y = size.height / 2;
    for (double x = 0; x < size.width; x += 7) {
      canvas.drawLine(Offset(x, y), Offset(x + 4, y), paint);
    }
  }

  @override
  bool shouldRepaint(_DashPainter old) => old.color != color || old.box != box;
}
