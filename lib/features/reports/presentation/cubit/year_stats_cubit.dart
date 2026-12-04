import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../transactions/domain/transaction_list_item.dart';
import '../../../transactions/domain/transactions_repository.dart';
import '../../domain/year_stats.dart';
import 'year_stats_state.dart';

/// «Отчёты → Статистика»: доход, расход и баланс по месяцам года, итог
/// года; обновляется вживую. Годы после текущего не листаются.
@injectable
class YearStatsCubit extends Cubit<YearStatsState> {
  YearStatsCubit(this._repo, {@ignoreParam DateTime Function()? clock})
    : super(_initial((clock ?? DateTime.now)())) {
    _watch(state.year);
  }

  final TransactionsRepository _repo;
  StreamSubscription<List<TransactionListItem>>? _sub;

  static YearStatsState _initial(DateTime now) =>
      YearStatsState(year: now.year, today: now);

  void previousYear() => _show(state.year - 1);

  void nextYear() {
    if (state.canGoNext) _show(state.year + 1);
  }

  void _show(int year) {
    if (isClosed) return;
    emit(state.copyWith(year: year, stats: null));
    _watch(year);
  }

  void _watch(int year) {
    _sub?.cancel();
    _sub = _repo
        .watchTransactionsBetween(DateTime(year), DateTime(year + 1))
        .listen((List<TransactionListItem> items) {
          if (isClosed || state.year != year) return;
          emit(
            state.copyWith(
              stats: YearStats.of(items, year: year, today: state.today),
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
