import '../../../core/enums.dart';
import '../../budgets/domain/budget_progress.dart';

/// Число дней в месяце даты [date].
int daysInMonth(DateTime date) => DateTime(date.year, date.month + 1, 0).day;

/// Сколько дней осталось в месяце, включая [today].
int daysLeftInMonth(DateTime today) => daysInMonth(today) - today.day + 1;

/// Лимит бюджета, приведённый к месяцу из [daysInMonth] дней: месячный —
/// как есть, недельный — ×(дней/7), с округлением вниз до тиына.
int monthlyLimitMinor(
  BudgetPeriod period,
  int limitMinor, {
  required int daysInMonth,
}) => switch (period) {
  BudgetPeriod.month => limitMinor,
  BudgetPeriod.week => limitMinor * daysInMonth ~/ 7,
};

/// Месячные лимиты по категориям: у категории с несколькими бюджетами —
/// сумма их приведённых лимитов. Общий бюджет (без категории) не входит.
Map<int, int> monthlyLimitsByCategory(
  Iterable<BudgetProgress> budgets, {
  required int daysInMonth,
}) {
  final Map<int, int> limits = <int, int>{};
  for (final BudgetProgress b in budgets) {
    final int? category = b.categoryId;
    if (category == null) continue;
    final int monthly = monthlyLimitMinor(
      b.period,
      b.limitMinor,
      daysInMonth: daysInMonth,
    );
    limits.update(
      category,
      (int sum) => sum + monthly,
      ifAbsent: () => monthly,
    );
  }
  return limits;
}

/// Бюджет месяца для темпа и «можно сегодня»: общий бюджет, если задан,
/// иначе сумма месячных лимитов категорий; без бюджетов — ноль.
int monthBudgetMinor(
  Iterable<BudgetProgress> budgets, {
  required int daysInMonth,
}) {
  final BudgetProgress? overall = budgets
      .where((BudgetProgress b) => b.isOverall)
      .firstOrNull;
  if (overall != null) {
    return monthlyLimitMinor(
      overall.period,
      overall.limitMinor,
      daysInMonth: daysInMonth,
    );
  }
  return monthlyLimitsByCategory(
    budgets,
    daysInMonth: daysInMonth,
  ).values.fold(0, (int a, int b) => a + b);
}
