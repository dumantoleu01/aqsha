import 'dart:math' as math;
import 'dart:ui' show PathMetric;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/month_pace.dart';
import 'pace_axis_labels.dart';

/// График «Түн»: накопленные траты до сегодня сплошной линией, пунктир
/// темпа на весь месяц и точка «сегодня»; под ним — «1 дек · сегодня ·
/// 31 дек». Линия прорисовывается за [AppMotion.draw], при «Уменьшить
/// движение» — сразу.
class PaceChart extends StatelessWidget {
  const PaceChart({
    super.key,
    required this.pace,
    required this.today,
    this.height = 96,
  });

  final MonthPace pace;

  /// Сегодня — для подписей начала и конца месяца.
  final DateTime today;
  final double height;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final SkinTokens skin = context.skin;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Semantics(
          image: true,
          label: l.dashPaceChart,
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: 1),
            duration: AppMotion.of(context, AppMotion.draw),
            curve: AppMotion.emphasized,
            builder: (BuildContext context, double t, Widget? _) => CustomPaint(
              size: Size.fromHeight(height),
              painter: PaceChartPainter(
                pace: pace,
                progress: t,
                lineColor: skin.accent,
                guideColor: skin.muted,
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        PaceAxisLabels(
          start: shortDayMonth(DateTime(today.year, today.month), lang),
          today: l.dashTodayMark,
          end: shortDayMonth(
            DateTime(today.year, today.month, pace.daysInMonth),
            lang,
          ),
          todayFraction: pace.today / pace.daysInMonth,
        ),
      ],
    );
  }
}

/// Рисует [PaceChart]: [progress] 0…1 — какая часть линии трат уже
/// прорисована; точка «сегодня» появляется в конце.
class PaceChartPainter extends CustomPainter {
  PaceChartPainter({
    required this.pace,
    required this.progress,
    required this.lineColor,
    required this.guideColor,
  });

  final MonthPace pace;
  final double progress;
  final Color lineColor;
  final Color guideColor;

  /// Поля сверху и снизу — место под точку «сегодня».
  static const double _inset = 11;

  @override
  void paint(Canvas canvas, Size size) {
    final int? target = pace.targetMinor;
    final int top = math.max(1, math.max(target ?? 0, pace.spentMinor));
    Offset at(int day, int minor) => Offset(
      size.width * day / pace.daysInMonth,
      size.height - _inset - (size.height - 2 * _inset) * minor / top,
    );

    if (target != null) {
      _dashed(canvas, at(0, 0), at(pace.daysInMonth, target));
    }
    final Path spent = Path()..moveTo(at(0, 0).dx, at(0, 0).dy);
    for (int day = 1; day <= pace.today; day++) {
      final Offset p = at(day, pace.cumulativeMinor[day]);
      spent.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(_head(spent), _stroke(lineColor, 3));

    final double dot = ((progress - 0.85) / 0.15).clamp(0, 1);
    if (dot == 0) return;
    final Offset today = at(pace.today, pace.spentMinor);
    canvas
      ..drawCircle(
        today,
        11 * dot,
        Paint()..color = lineColor.withValues(alpha: 0.2),
      )
      ..drawCircle(today, 5 * dot, Paint()..color = lineColor);
  }

  /// Начало пути [path] длиной в [progress] от всей длины.
  Path _head(Path path) {
    if (progress >= 1) return path;
    final Path head = Path();
    for (final PathMetric m in path.computeMetrics()) {
      head.addPath(m.extractPath(0, m.length * progress), Offset.zero);
    }
    return head;
  }

  /// Пунктир 4 на 5, как в макете.
  void _dashed(Canvas canvas, Offset from, Offset to) {
    final Paint paint = _stroke(guideColor, 1.5)..strokeCap = StrokeCap.butt;
    final Offset step = to - from;
    final double length = step.distance;
    for (double d = 0; d < length; d += 9) {
      final double end = math.min(d + 4, length);
      canvas.drawLine(
        from + step * (d / length),
        from + step * (end / length),
        paint,
      );
    }
  }

  static Paint _stroke(Color color, double width) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  @override
  bool shouldRepaint(PaceChartPainter old) =>
      old.pace != pace ||
      old.progress != progress ||
      old.lineColor != lineColor ||
      old.guideColor != guideColor;
}
