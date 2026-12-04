import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/calendar/calendar_month.dart';

part 'month_picker_state.freezed.dart';

/// Шторка выбора месяца: год, текущий и выбранный месяц, расходы месяцев.
@freezed
abstract class MonthPickerState with _$MonthPickerState {
  const MonthPickerState._();

  const factory MonthPickerState({
    required int year,

    /// Месяц сегодняшней даты: дальше — будущее.
    required CalendarMonth current,

    /// Месяц, открытый сейчас в «Операциях» (календаре).
    required CalendarMonth selected,

    /// Расходы месяцев года: номер месяца → тиыны; `null` — грузятся.
    Map<int, int>? expenses,
  }) = _MonthPickerState;

  bool get canGoNextYear => year < current.year;

  bool isFuture(CalendarMonth month) => month.isAfter(current);
}
