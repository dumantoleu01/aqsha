import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/enums.dart';
import '../../../transactions/domain/transaction_list_item.dart';
import '../../../transactions/domain/transactions_repository.dart';
import '../../domain/charts_report.dart';
import '../../domain/period_range.dart';
import '../../domain/period_series.dart';
import 'charts_state.dart';

/// «Отчёты → Графики»: следит за записями выбранного периода и пяти
/// предыдущих (для «Динамики» и сравнения) и пересчитывает отчёт вживую.
/// Будущие периоды не выбираются.
@injectable
class ChartsCubit extends Cubit<ChartsState> {
  ChartsCubit(this._repo, {@ignoreParam DateTime Function()? clock})
    : super(ChartsState.initial((clock ?? DateTime.now)())) {
    _watch();
  }

  final TransactionsRepository _repo;
  StreamSubscription<List<TransactionListItem>>? _sub;

  /// Записи окна выбранного периода — чтобы сменить вид без запроса.
  List<TransactionListItem>? _items;

  /// Расходы или доходы.
  void setKind(EntryType kind) {
    if (isClosed || kind == state.kind) return;
    final List<TransactionListItem>? items = _items;
    emit(
      state.copyWith(
        kind: kind,
        report: items == null ? null : _report(items, kind, state.selected),
      ),
    );
  }

  /// Неделя, месяц или год — текущий. Свой период — [setCustomRange].
  void setPeriodType(PeriodType type) {
    if (type == PeriodType.custom) return;
    select(PeriodRange.of(type, state.today));
  }

  /// Свой период: с [first] по [last] включительно.
  void setCustomRange(DateTime first, DateTime last) =>
      select(PeriodRange.custom(first, last));

  void select(PeriodRange range) {
    if (isClosed || range == state.selected) return;
    if (range.start.isAfter(state.today)) return;
    emit(state.copyWith(selected: range, report: null));
    _watch();
  }

  void _watch() {
    final PeriodRange selected = state.selected;
    _items = null;
    _sub?.cancel();
    final DateTime from = selected.shift(1 - periodSeriesLength).start;
    _sub = _repo.watchTransactionsBetween(from, selected.end).listen((
      List<TransactionListItem> items,
    ) {
      if (isClosed || state.selected != selected) return;
      _items = items;
      emit(state.copyWith(report: _report(items, state.kind, selected)));
    });
  }

  ChartsReport _report(
    List<TransactionListItem> items,
    EntryType kind,
    PeriodRange selected,
  ) => ChartsReport.of(
    items,
    kind: kind,
    selected: selected,
    today: state.today,
  );

  @override
  Future<void> close() async {
    await _sub?.cancel();
    return super.close();
  }
}
