import 'package:flutter/material.dart';

import '../../../../core/theme/app_skin.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/compact_money_label.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/month_calendar.dart';

/// Сетка месяца с понедельника (дни недели — по языку): в дне — доход
/// («+450к») и расход («2,9к»), сегодня — в рамке акцента, будущие дни —
/// контуром и не нажимаются, кроме дней с платежом по графику (точка). У
/// «Дала» день тем гуще акцентом, чем больше в нём потрачено.
class MonthCalendarGrid extends StatelessWidget {
  const MonthCalendarGrid({
    super.key,
    required this.calendar,
    required this.onDay,
  });

  final MonthCalendar calendar;

  /// Тап по прошедшему (или сегодняшнему) дню или дню с платежом.
  final ValueChanged<DateTime> onDay;

  /// Ключ клетки дня [day] (с 1).
  static Key dayKey(int day) => ValueKey<String>('calendar-day-$day');

  static const double _gap = 4;

  @override
  Widget build(BuildContext context) {
    final String lang = Localizations.localeOf(context).languageCode;
    final List<Widget?> cells = <Widget?>[
      for (int i = 0; i < calendar.leadingBlanks; i++) null,
      for (final CalendarDay d in calendar.days)
        _DayCell(
          key: dayKey(d.day),
          day: d,
          onTap: d.isFuture && !d.hasPlannedPayment
              ? null
              : () => onDay(calendar.month.day(d.day)),
        ),
    ];
    while (cells.length % 7 != 0) {
      cells.add(null);
    }
    final TextStyle? weekday = Theme.of(context).textTheme.labelSmall?.copyWith(
      color: context.skin.muted,
      fontWeight: FontWeight.w700,
    );
    return Column(
      spacing: _gap,
      children: <Widget>[
        _row(<Widget>[
          for (final String w in shortWeekdays(lang, firstDayOfWeekIndex: 1))
            Text(w, textAlign: TextAlign.center, style: weekday),
        ]),
        for (int i = 0; i < cells.length; i += 7)
          _row(<Widget>[
            for (final Widget? c in cells.sublist(i, i + 7))
              SizedBox(height: 52, child: c),
          ]),
      ],
    );
  }

  Widget _row(List<Widget> children) => Row(
    spacing: _gap,
    children: <Widget>[for (final Widget c in children) Expanded(child: c)],
  );
}

class _DayCell extends StatelessWidget {
  const _DayCell({super.key, required this.day, required this.onTap});

  final CalendarDay day;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final BorderRadius radius = BorderRadius.circular(9);
    final Color? fill = day.isFuture
        ? null
        : (skin.skin == AppSkin.dala
              ? Color.lerp(skin.surface, skin.accent, 0.08 + day.share * 0.4)
              : skin.surface);
    return Material(
      color: fill ?? Colors.transparent,
      elevation: day.isFuture ? 0 : skin.cardElevation,
      shadowColor: skin.shadow,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: day.isToday
            ? BorderSide(color: skin.accent, width: 2)
            : (day.isFuture ? BorderSide(color: skin.line) : BorderSide.none),
      ),
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Stack(
          children: <Widget>[
            Positioned.fill(child: _DayContent(day: day)),
            if (day.hasPlannedPayment)
              Positioned(
                top: 4,
                right: 4,
                child: CircleAvatar(radius: 2.5, backgroundColor: skin.ink),
              ),
          ],
        ),
      ),
    );
  }
}

/// Число и суммы дня.
class _DayContent extends StatelessWidget {
  const _DayContent({required this.day});

  final CalendarDay day;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final TextStyle small = skin.amount(
      text.labelSmall!.copyWith(fontSize: 9.5, height: 1.15),
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(2, 4, 2, 2),
      child: Column(
        children: <Widget>[
          Text(
            '${day.day}',
            style: text.labelMedium?.copyWith(
              color: day.isToday
                  ? skin.accent
                  : (day.isFuture ? skin.muted : skin.ink),
              fontWeight: day.isFuture ? FontWeight.w500 : FontWeight.w700,
            ),
          ),
          if (day.incomeMinor > 0)
            _Amount(
              '+${compactMoneyLabel(l, day.incomeMinor)}',
              small.copyWith(color: skin.income, fontWeight: FontWeight.w800),
            ),
          if (day.expenseMinor > 0)
            _Amount(
              compactMoneyLabel(l, day.expenseMinor),
              small.copyWith(
                color: skin.ink.withValues(alpha: 0.72),
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }
}

class _Amount extends StatelessWidget {
  const _Amount(this.text, this.style);

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    child: Text(text, maxLines: 1, style: style),
  );
}
