import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/money/money.dart';
import '../../domain/budget_progress.dart';
import '../../domain/budgets_repository.dart';
import 'overall_budget_form_state.dart';

/// Форма общего бюджета месяца: лимит в месяц на все расходы. Сохранить —
/// создать или поменять; «Убрать» — удалить общий бюджет.
@injectable
class OverallBudgetFormCubit extends Cubit<OverallBudgetFormState> {
  OverallBudgetFormCubit(this._repo) : super(const OverallBudgetFormState());

  final BudgetsRepository _repo;
  BudgetProgress? _current;

  Future<void> load() async {
    final List<BudgetProgress> budgets = await _repo.watchBudgets().first;
    _current = budgets.where((BudgetProgress b) => b.isOverall).firstOrNull;
    if (isClosed) return;
    emit(
      OverallBudgetFormState(
        loaded: true,
        currentLimitMinor: _current?.limitMinor,
      ),
    );
  }

  /// Лимит из ввода «300 000»; не сумма больше нуля — [invalid].
  Future<void> save(String text) async {
    final int limit = Money.tryParse(text)?.minorUnits ?? 0;
    if (limit <= 0) {
      emit(state.copyWith(invalid: true));
      return;
    }
    emit(state.copyWith(invalid: false, saving: true));
    await _repo.saveOverallBudget(limitMinor: limit);
    if (!isClosed) emit(state.copyWith(saved: true));
  }

  /// Убрать общий бюджет (если был).
  Future<void> remove() async {
    final BudgetProgress? current = _current;
    if (current != null) await _repo.deleteBudget(current.id);
    if (!isClosed) emit(state.copyWith(saved: true));
  }
}
