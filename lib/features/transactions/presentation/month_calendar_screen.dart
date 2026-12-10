import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/calendar/calendar_month.dart';
import '../../../core/di/injection.dart';
import '../../../core/money/money.dart';
import '../../../core/theme/skin_context.dart';
import '../../../core/theme/skin_tokens.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/month_calendar.dart';
import 'cubit/month_calendar_cubit.dart';
import 'cubit/month_calendar_state.dart';
import 'widgets/day_entries_sheet.dart';
import 'widgets/month_calendar_grid.dart';
import 'widgets/month_picker_sheet.dart';
import 'widgets/month_title.dart';

/// Календарь месяца [month]: итоги месяца и сетка дней с расходом и
/// доходом; тап по дню — шторка с записями дня. Свайп влево-вправо и
/// «Декабрь 2026 ▾» — другой месяц, «Сегодня» — текущий.
class MonthCalendarScreen extends StatelessWidget {
  const MonthCalendarScreen({
    super.key,
    required this.month,
    this.accountIds = const <int>{},
  });

  final CalendarMonth month;

  /// Счета, как в «Операциях»; пусто — все.
  final Set<int> accountIds;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MonthCalendarCubit>(
      create: (_) =>
          getIt<MonthCalendarCubit>()..open(month, accountIds: accountIds),
      child: const _CalendarView(),
    );
  }
}

class _CalendarView extends StatelessWidget {
  const _CalendarView();

  static const double _swipeVelocity = 300;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final MonthCalendarCubit cubit = context.read<MonthCalendarCubit>();
    final MonthCalendarState state = context.watch<MonthCalendarCubit>().state;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: MonthTitle(
          month: state.month,
          onTap: () async {
            final CalendarMonth? m = await showMonthPicker(
              context,
              selected: state.month,
            );
            if (m != null) cubit.showMonth(m);
          },
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => cubit.showMonth(cubit.currentMonth),
            child: Text(l.dayToday),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: GestureDetector(
        onHorizontalDragEnd: (DragEndDetails d) {
          final double v = d.primaryVelocity ?? 0;
          if (v > _swipeVelocity) cubit.showMonth(state.month.previous);
          if (v < -_swipeVelocity) cubit.showMonth(state.month.next);
        },
        child: switch (state) {
          MonthCalendarLoading() => const SizedBox.expand(),
          MonthCalendarLoaded(:final MonthCalendar calendar) => ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            children: <Widget>[
              _MonthTotalsLine(calendar: calendar),
              const SizedBox(height: 10),
              MonthCalendarGrid(
                calendar: calendar,
                onDay: (DateTime day) => showDayEntriesSheet(
                  context,
                  day,
                  accountIds: cubit.accountIds,
                ),
              ),
              if (calendar.days.any((CalendarDay d) => d.hasPlannedPayment))
                const _Legend(),
            ],
          ),
        },
      ),
    );
  }
}

/// «Расходы 186 400 ₸   Доходы 450 000 ₸».
class _MonthTotalsLine extends StatelessWidget {
  const _MonthTotalsLine({required this.calendar});

  final MonthCalendar calendar;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final TextStyle base = Theme.of(
      context,
    ).textTheme.labelLarge!.copyWith(color: skin.muted);
    TextSpan part(String label, int minor, Color color) => TextSpan(
      children: <InlineSpan>[
        TextSpan(text: '$label '),
        TextSpan(
          text: Money(minor).format(),
          style: skin.amount(
            base.copyWith(color: color, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 18,
      children: <Widget>[
        Text.rich(
          part(l.dashExpense, calendar.totals.expenseMinor, skin.ink),
          style: base,
        ),
        Text.rich(
          part(l.dashIncome, calendar.totals.incomeMinor, skin.income),
          style: base,
        ),
      ],
    );
  }
}

/// Подпись точки: «платёж по графику».
class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 6,
        children: <Widget>[
          CircleAvatar(radius: 3, backgroundColor: skin.ink),
          Text(
            AppLocalizations.of(context).calPlanned,
            style: Theme.of(
              context,
            ).textTheme.labelSmall?.copyWith(color: skin.muted),
          ),
        ],
      ),
    );
  }
}
