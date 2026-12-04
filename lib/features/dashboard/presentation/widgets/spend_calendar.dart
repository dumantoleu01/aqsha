import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/date_labels.dart';
import '../../domain/daily_spend.dart';

/// Календарь трат «Дала»: месяц сеткой в 7 колонок, дни недели по локали.
/// Цвет дня — от подложки до акцента по доле от самого затратного дня,
/// сегодня — в рамке, будущие дни — контуром. Тап по прошедшему дню —
/// [onDay] с его датой.
class SpendCalendar extends StatelessWidget {
  const SpendCalendar({
    super.key,
    required this.daily,
    required this.month,
    this.onDay,
  });

  final DailySpend daily;

  /// Любая дата месяца календаря.
  final DateTime month;

  final ValueChanged<DateTime>? onDay;

  /// Ключ ячейки дня [day] (с 1).
  static Key dayKey(int day) => ValueKey<String>('spend-day-$day');

  static const double _gap = 5;

  @override
  Widget build(BuildContext context) {
    final String lang = Localizations.localeOf(context).languageCode;
    final int first = MaterialLocalizations.of(context).firstDayOfWeekIndex;
    // DateTime.weekday: пн = 1 … вс = 7; % 7 — счёт с воскресенья.
    final int offset =
        (DateTime(month.year, month.month).weekday % 7 - first) % 7;
    final List<Widget?> cells = <Widget?>[
      for (int i = 0; i < offset; i++) null,
      for (int day = 1; day <= daily.daysInMonth; day++)
        _DayCell(
          day: day,
          daily: daily,
          onTap: onDay == null || daily.isFuture(day)
              ? null
              : () => onDay!(DateTime(month.year, month.month, day)),
        ),
    ];
    while (cells.length % 7 != 0) {
      cells.add(null);
    }
    return Column(
      spacing: _gap,
      children: <Widget>[
        _row(<Widget>[
          for (final String w in shortWeekdays(
            lang,
            firstDayOfWeekIndex: first,
          ))
            _Weekday(label: w),
        ]),
        for (int i = 0; i < cells.length; i += 7)
          _row(<Widget>[
            for (final Widget? c in cells.sublist(i, i + 7))
              AspectRatio(aspectRatio: 1.2, child: c ?? const SizedBox()),
          ]),
      ],
    );
  }

  Widget _row(List<Widget> children) => Row(
    spacing: _gap,
    children: <Widget>[for (final Widget c in children) Expanded(child: c)],
  );
}

class _Weekday extends StatelessWidget {
  const _Weekday({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) => Text(
    label,
    textAlign: TextAlign.center,
    style: Theme.of(context).textTheme.labelSmall?.copyWith(
      color: context.skin.muted,
      fontWeight: FontWeight.w600,
    ),
  );
}

class _DayCell extends StatelessWidget {
  const _DayCell({required this.day, required this.daily, this.onTap});

  final int day;
  final DailySpend daily;
  final VoidCallback? onTap;

  /// С какой интенсивности число пишется светлым по акценту.
  static const double _onAccentFrom = 0.55;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final bool future = daily.isFuture(day);
    final double v = daily.intensity(day);
    final Color ink = future
        ? skin.muted
        : (v >= _onAccentFrom ? skin.onAccent : skin.ink);
    return Semantics(
      label: future
          ? '$day'
          : '$day: ${Money(daily.byDayMinor[day - 1]).format()}',
      button: onTap != null,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: DecoratedBox(
          key: SpendCalendar.dayKey(day),
          decoration: BoxDecoration(
            color: future ? null : Color.lerp(skin.surface2, skin.accent, v),
            borderRadius: BorderRadius.circular(8),
            border: day == daily.today
                ? Border.all(color: skin.ink, width: 2)
                : (future ? Border.all(color: skin.line) : null),
          ),
          child: Center(
            child: Text(
              '$day',
              style: skin.amount(
                Theme.of(context).textTheme.labelSmall!.copyWith(
                  color: ink,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
