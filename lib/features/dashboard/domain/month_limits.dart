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
/// сумма их приведённых лимитов.
Map<int, int> monthlyLimitsByCategory(
  Iterable<BudgetProgress> budgets, {
  required int daysInMonth,
}) {
  final Map<int, int> limits = <int, int>{};
  for (final BudgetProgress b in budgets) {
    final int monthly = monthlyLimitMinor(
      b.period,
      b.limitMinor,
      daysInMonth: daysInMonth,
    );
    limits.update(
      b.categoryId,
      (int sum) => sum + monthly,
      ifAbsent: () => monthly,
    );
  }
  return limits;
}
