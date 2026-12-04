import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/budget_progress.dart';
import '../../domain/budgets_repository.dart';
import '../../domain/month_budget_status.dart';
import 'budgets_state.dart';

/// «Отчёты → Бюджеты»: общий бюджет месяца с его статусом на сегодня и
/// бюджеты категорий; обновляется вживую.
@injectable
class BudgetsCubit extends Cubit<BudgetsState> {
  BudgetsCubit(this._repo, {@ignoreParam DateTime Function()? clock})
    : _clock = clock ?? DateTime.now,
      super(const BudgetsState.loading()) {
    _sub = _repo.watchBudgets().listen(_onBudgets);
  }

  final BudgetsRepository _repo;
  final DateTime Function() _clock;
  late final StreamSubscription<List<BudgetProgress>> _sub;

  Future<void> delete(int id) => _repo.deleteBudget(id);

  void _onBudgets(List<BudgetProgress> budgets) {
    if (isClosed) return;
    final DateTime today = _clock();
    final BudgetProgress? overall = budgets
        .where((BudgetProgress b) => b.isOverall)
        .firstOrNull;
    emit(
      BudgetsState.loaded(
        categoryBudgets: <BudgetProgress>[
          for (final BudgetProgress b in budgets)
            if (!b.isOverall) b,
        ],
        overall: overall,
        overallStatus: overall == null
            ? null
            : MonthBudgetStatus.of(
                limitMinor: overall.limitMinor,
                spentMinor: overall.spentMinor,
                today: today,
              ),
        today: today,
      ),
    );
  }

  @override
  Future<void> close() async {
    await _sub.cancel();
    return super.close();
  }
}
