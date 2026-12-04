import 'package:freezed_annotation/freezed_annotation.dart';

import 'category_spending.dart';

part 'category_fill.freezed.dart';

/// Сколько категорий в сетке пузырей «Pop».
const int categoryFillCount = 6;

/// Заполнение пузыря категории: трата месяца от месячного лимита бюджета,
/// а без бюджета — доля от всех трат месяца.
@freezed
abstract class CategoryFill with _$CategoryFill {
  const CategoryFill._();

  const factory CategoryFill({
    required CategorySpending category,

    /// Месячный лимит бюджетов категории; `null` — бюджета нет.
    int? limitMinor,
    required int totalExpenseMinor,
  }) = _CategoryFill;

  int get spentMinor => category.totalMinor;

  bool get hasBudget => limitMinor != null;

  int get _baseMinor => limitMinor ?? totalExpenseMinor;

  /// Заполнение: с бюджетом может быть больше 1 (сверх лимита).
  double get ratio => _baseMinor <= 0 ? 0 : spentMinor / _baseMinor;

  /// Заполнение в целых процентах, с округлением до ближайшего.
  int get percent =>
      _baseMinor <= 0 ? 0 : (spentMinor * 100 + _baseMinor ~/ 2) ~/ _baseMinor;

  /// Потрачено больше лимита бюджета.
  bool get isOver {
    final int? limit = limitMinor;
    return limit != null && spentMinor > limit;
  }
}

/// До [count] категорий с наибольшими тратами месяца (без «без категории»)
/// и их заполнение по [monthlyLimits] (категория → месячный лимит).
List<CategoryFill> topCategoryFills({
  required List<CategorySpending> spending,
  required Map<int, int> monthlyLimits,
  required int totalExpenseMinor,
  int count = categoryFillCount,
}) {
  final List<CategorySpending> top =
      spending.where((CategorySpending c) => c.categoryId != null).toList()
        ..sort(
          (CategorySpending a, CategorySpending b) =>
              b.totalMinor.compareTo(a.totalMinor),
        );
  return <CategoryFill>[
    for (final CategorySpending c in top.take(count))
      CategoryFill(
        category: c,
        limitMinor: monthlyLimits[c.categoryId],
        totalExpenseMinor: totalExpenseMinor,
      ),
  ];
}
