import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/calendar/calendar_month.dart';
import '../../domain/month_calendar.dart';
import '../../domain/transaction_list_item.dart';
import '../../domain/transactions_repository.dart';
import 'month_calendar_state.dart';

/// Календарь месяца: расход и доход по дням, итоги месяца. Месяц
/// листается; будущие месяцы недоступны.
@injectable
class MonthCalendarCubit extends Cubit<MonthCalendarState> {
  MonthCalendarCubit(this._repo, {@ignoreParam DateTime Function()? clock})
    : _clock = clock ?? DateTime.now,
      super(
        MonthCalendarState.loading(CalendarMonth.of((clock ?? DateTime.now)())),
      );

  final TransactionsRepository _repo;
  final DateTime Function() _clock;
  StreamSubscription<List<TransactionListItem>>? _sub;

  CalendarMonth get currentMonth => CalendarMonth.of(_clock());

  /// Первый показ: месяц [month] (обычно — открытый в «Операциях»).
  void open(CalendarMonth month) => _load(month);

  /// Другой месяц; будущий и тот же — мимо.
  void showMonth(CalendarMonth month) {
    if (month == state.month || month.isAfter(currentMonth)) return;
    _load(month);
  }

  void _load(CalendarMonth month) {
    if (isClosed) return;
    emit(MonthCalendarState.loading(month));
    _sub?.cancel();
    _sub = _repo.watchTransactionsBetween(month.start, month.end).listen((
      List<TransactionListItem> items,
    ) {
      if (isClosed || state.month != month) return;
      emit(
        MonthCalendarState.loaded(
          MonthCalendar.build(month: month, items: items, today: _clock()),
        ),
      );
    });
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    return super.close();
  }
}
