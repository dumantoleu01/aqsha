import 'package:flutter/material.dart';

import '../../../../core/calendar/calendar_month.dart';
import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/date_labels.dart';
import '../cubit/month_picker_state.dart';

/// Месяц в сетке выбора: имя и расходы месяца. Открытый сейчас — в рамке
/// акцента, текущий — имя акцентом, будущие — приглушены и не нажимаются.
class MonthPickerCell extends StatelessWidget {
  const MonthPickerCell({
    super.key,
    required this.month,
    required this.state,
    required this.onTap,
  });

  final CalendarMonth month;
  final MonthPickerState state;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final String lang = Localizations.localeOf(context).languageCode;
    final bool future = state.isFuture(month);
    final bool selected = month == state.selected;
    final bool current = month == state.current;
    final BorderRadius radius = BorderRadius.circular(skin.controlRadius - 2);
    return Material(
      color: selected ? skin.surface : skin.surface2,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: selected
            ? BorderSide(color: skin.accent, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        borderRadius: radius,
        onTap: future ? null : onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              shortMonthName(month.start, lang),
              style: text.labelLarge?.copyWith(
                color: future
                    ? skin.muted
                    : (selected || current ? skin.accent : skin.ink),
                fontWeight: future ? FontWeight.w500 : FontWeight.w700,
              ),
            ),
            if (!future)
              Text(
                _expense(),
                style: skin.amount(
                  text.labelSmall!.copyWith(color: skin.muted),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Расходы месяца; ещё грузятся — пусто, не было — «—».
  String _expense() {
    final Map<int, int>? expenses = state.expenses;
    if (expenses == null) return '';
    final int minor = expenses[month.month] ?? 0;
    return minor == 0 ? '—' : Money(minor).roundedToMajor().format();
  }
}
