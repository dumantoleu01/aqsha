import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/calendar/calendar_month.dart';
import '../../domain/month_calendar.dart';

part 'month_calendar_state.freezed.dart';

@freezed
sealed class MonthCalendarState with _$MonthCalendarState {
  const factory MonthCalendarState.loading(CalendarMonth month) =
      MonthCalendarLoading;

  const factory MonthCalendarState.loaded(MonthCalendar calendar) =
      MonthCalendarLoaded;
}

extension MonthCalendarStateMonth on MonthCalendarState {
  CalendarMonth get month => switch (this) {
    MonthCalendarLoading(:final CalendarMonth month) => month,
    MonthCalendarLoaded(:final MonthCalendar calendar) => calendar.month,
  };
}
