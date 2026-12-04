import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/calendar/calendar_month.dart';
import '../../domain/transactions_repository.dart';
import 'month_picker_state.dart';

/// Выбор месяца: год (◂ 2026 ▸), под каждым месяцем — его расходы. Годы
/// после текущего не листаются.
@injectable
class MonthPickerCubit extends Cubit<MonthPickerState> {
  MonthPickerCubit(this._repo, {@ignoreParam DateTime Function()? clock})
    : super(_initial((clock ?? DateTime.now)()));

  final TransactionsRepository _repo;

  static MonthPickerState _initial(DateTime now) {
    final CalendarMonth current = CalendarMonth.of(now);
    return MonthPickerState(
      year: current.year,
      current: current,
      selected: current,
    );
  }

  /// Открыть на годе месяца [selected].
  Future<void> open(CalendarMonth selected) async {
    emit(state.copyWith(selected: selected));
    await _showYear(selected.year);
  }

  Future<void> previousYear() => _showYear(state.year - 1);

  Future<void> nextYear() async {
    if (state.canGoNextYear) await _showYear(state.year + 1);
  }

  Future<void> _showYear(int year) async {
    if (isClosed) return;
    emit(state.copyWith(year: year, expenses: null));
    final Map<int, int> expenses = await _repo.expenseByMonth(year);
    if (isClosed || state.year != year) return;
    emit(state.copyWith(expenses: expenses));
  }
}
