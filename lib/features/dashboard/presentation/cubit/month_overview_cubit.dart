import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../budgets/domain/budget_progress.dart';
import '../../../budgets/domain/budgets_repository.dart';
import '../../domain/analytics_repository.dart';
import '../../domain/month_overview.dart';
import '../../domain/period_summary.dart';
import 'month_overview_state.dart';

/// Сводка текущего месяца для фирменных блоков дашборда (Түн, Дала, Pop):
/// следит за расходами месяца, прошлого месяца и бюджетами.
@injectable
class MonthOverviewCubit extends Cubit<MonthOverviewState> {
  MonthOverviewCubit(
    this._analytics,
    this._budgets, {
    @ignoreParam DateTime Function()? clock,
  }) : _today = (clock ?? DateTime.now)(),
       super(const MonthOverviewState.loading()) {
    final DateTime start = DateTime(_today.year, _today.month);
    _subscriptions.addAll(<StreamSubscription<Object?>>[
      _analytics
          .watchPeriod(start, DateTime(_today.year, _today.month + 1))
          .listen((PeriodSummary s) {
            _month = s;
            _publish();
          }),
      _analytics
          .watchPeriod(DateTime(_today.year, _today.month - 1), start)
          .listen((PeriodSummary s) {
            _previousExpenseMinor = s.expenseMinor;
            _publish();
          }),
      _budgets.watchBudgets().listen((List<BudgetProgress> b) {
        _budgetList = b;
        _publish();
      }),
    ]);
  }

  final AnalyticsRepository _analytics;
  final BudgetsRepository _budgets;
  final DateTime _today;
  final List<StreamSubscription<Object?>> _subscriptions =
      <StreamSubscription<Object?>>[];

  PeriodSummary? _month;
  int? _previousExpenseMinor;
  List<BudgetProgress>? _budgetList;

  void _publish() {
    final PeriodSummary? month = _month;
    final int? previous = _previousExpenseMinor;
    final List<BudgetProgress>? budgets = _budgetList;
    if (isClosed || month == null || previous == null || budgets == null) {
      return;
    }
    emit(
      MonthOverviewState.loaded(
        MonthOverview.build(
          today: _today,
          month: month,
          previousMonthExpenseMinor: previous,
          budgets: budgets,
        ),
      ),
    );
  }

  @override
  Future<void> close() async {
    // Все подписки — сразу: при отмене по очереди остальные запросы drift
    // живут, пока не завершится отмена первой.
    await Future.wait(
      _subscriptions.map((StreamSubscription<Object?> s) => s.cancel()),
    );
    return super.close();
  }
}
