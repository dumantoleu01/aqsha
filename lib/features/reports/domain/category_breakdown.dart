import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums.dart';
import '../../dashboard/domain/category_spending.dart';
import '../../transactions/domain/transaction_list_item.dart';
import 'period_range.dart';
import 'period_totals.dart';

part 'category_breakdown.freezed.dart';

/// Структура расходов (или доходов) периода по категориям: крупные сверху.
/// Записи без категории — одной строкой с `categoryId == null`.
@freezed
abstract class CategoryBreakdown with _$CategoryBreakdown {
  const CategoryBreakdown._();

  const factory CategoryBreakdown({
    required List<CategorySpending> categories,
  }) = _CategoryBreakdown;

  factory CategoryBreakdown.of(
    Iterable<TransactionListItem> items, {
    required EntryType kind,
    required PeriodRange range,
  }) {
    final Map<int?, CategorySpending> byCategory = <int?, CategorySpending>{};
    for (final TransactionListItem i in entriesIn(items, kind, range)) {
      final CategorySpending? prev = byCategory[i.categoryId];
      byCategory[i.categoryId] = CategorySpending(
        categoryId: i.categoryId,
        nameKk: i.categoryNameKk,
        nameRu: i.categoryNameRu,
        iconCodePoint: i.categoryIconCodePoint,
        colorValue: i.categoryColorValue,
        totalMinor: (prev?.totalMinor ?? 0) + i.amountMinor,
      );
    }
    return CategoryBreakdown(
      categories: byCategory.values.toList()
        ..sort(
          (CategorySpending a, CategorySpending b) =>
              b.totalMinor.compareTo(a.totalMinor),
        ),
    );
  }

  int get totalMinor =>
      categories.fold(0, (int sum, CategorySpending c) => sum + c.totalMinor);

  /// Доля суммы [minor] от всего периода в целых процентах.
  int percentOf(int minor) => wholePercent(minor, totalMinor);

  /// Доли пончика: [top] крупных категорий и «Другое» из остальных. Если
  /// «Другое» вышло бы из одной категории — она показывается сама.
  List<BreakdownSlice> slices(int top) {
    if (categories.length <= top + 1) {
      return <BreakdownSlice>[
        for (final CategorySpending c in categories)
          BreakdownSlice(category: c, minor: c.totalMinor),
      ];
    }
    final int rest = categories
        .skip(top)
        .fold(0, (int sum, CategorySpending c) => sum + c.totalMinor);
    return <BreakdownSlice>[
      for (final CategorySpending c in categories.take(top))
        BreakdownSlice(category: c, minor: c.totalMinor),
      BreakdownSlice(minor: rest),
    ];
  }
}

/// Доля пончика: категория или «Другое» (`category == null`).
@freezed
abstract class BreakdownSlice with _$BreakdownSlice {
  const BreakdownSlice._();

  const factory BreakdownSlice({
    CategorySpending? category,
    required int minor,
  }) = _BreakdownSlice;

  bool get isOther => category == null;
}
