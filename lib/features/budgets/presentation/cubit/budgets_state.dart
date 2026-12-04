import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/budget_progress.dart';
import '../../domain/month_budget_status.dart';

part 'budgets_state.freezed.dart';

@freezed
sealed class BudgetsState with _$BudgetsState {
  const factory BudgetsState.loading() = BudgetsLoading;

  const factory BudgetsState.loaded({
    /// Бюджеты категорий (общий — отдельно).
    required List<BudgetProgress> categoryBudgets,

    /// Общий бюджет месяца; не задан — `null`.
    BudgetProgress? overall,

    /// Общий бюджет на сегодня: осталось, «≈ в день», темп.
    MonthBudgetStatus? overallStatus,

    /// Сегодня — для риски темпа на полосах категорий.
    required DateTime today,
  }) = BudgetsLoaded;
}
