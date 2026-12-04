import 'package:flutter/material.dart';

import '../../domain/period_range.dart';
import '../cubit/charts_cubit.dart';
import '../cubit/charts_state.dart';

/// «Свой период»: календарь диапазона дат по сегодня; выбрали — в
/// [cubit]. Открывается на текущем своём периоде или на этом месяце.
Future<void> pickCustomRange(
  BuildContext context,
  ChartsCubit cubit,
  ChartsState state,
) async {
  final DateTime today = DateUtils.dateOnly(state.today);
  final PeriodRange current = state.periodType == PeriodType.custom
      ? state.selected
      : PeriodRange.of(PeriodType.month, today).firstDays(today.day);
  final DateTimeRange? picked = await showDateRangePicker(
    context: context,
    firstDate: DateTime(2000),
    lastDate: today,
    initialDateRange: DateTimeRange(
      start: current.start,
      end: current.last.isAfter(today) ? today : current.last,
    ),
  );
  if (picked != null) cubit.setCustomRange(picked.start, picked.end);
}
