import '../../../core/enums.dart';
import 'budget_progress.dart';

abstract interface class BudgetsRepository {
  /// Бюджеты с уже посчитанной потраченной суммой за текущий период. У
  /// общего бюджета (без категории) потрачено — все расходы месяца.
  Stream<List<BudgetProgress>> watchBudgets();

  /// Общий бюджет месяца: создаёт или меняет лимит (он всегда один).
  Future<void> saveOverallBudget({required int limitMinor});

  Future<int> createBudget({
    required int categoryId,
    required BudgetPeriod period,
    required int limitMinor,
  });

  Future<void> deleteBudget(int id);
}
