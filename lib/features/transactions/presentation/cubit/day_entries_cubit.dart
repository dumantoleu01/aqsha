import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/ledger_day.dart';
import '../../domain/transaction_list_item.dart';
import '../../domain/transactions_repository.dart';
import 'day_entries_state.dart';

/// Шторка «Записи за день»: подтверждённые записи одного дня, вживую —
/// после правки записи шторка показывает новое.
@injectable
class DayEntriesCubit extends Cubit<DayEntriesState> {
  DayEntriesCubit(this._repo) : super(const DayEntriesState.loading());

  final TransactionsRepository _repo;
  StreamSubscription<List<TransactionListItem>>? _sub;

  /// День [date] (время не важно) по счетам [accountIds] (пусто — все).
  void open(DateTime date, {Set<int> accountIds = const <int>{}}) {
    final DateTime day = DateTime(date.year, date.month, date.day);
    _sub?.cancel();
    _sub = _repo
        .watchTransactionsBetween(
          day,
          DateTime(day.year, day.month, day.day + 1),
          accountIds: accountIds,
        )
        .listen((List<TransactionListItem> items) {
          if (isClosed) return;
          emit(DayEntriesState.loaded(LedgerDay(date: day, items: items)));
        });
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    return super.close();
  }
}
