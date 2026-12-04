import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums.dart';
import '../../transactions/domain/transaction_list_item.dart';
import 'period_range.dart';
import 'period_totals.dart';

part 'period_comparison.freezed.dart';

/// Больше, меньше или столько же, сколько в предыдущем периоде.
enum ComparisonTrend { more, less, same }

/// Сравнение выбранного периода с предыдущим за ОДИНАКОВОЕ число дней:
/// идущий период — с 1-го дня по сегодня против стольких же первых дней
/// предыдущего (короче — весь), прошедший — целиком против стольких же
/// дней предыдущего. Переводы не входят.
@freezed
abstract class PeriodComparison with _$PeriodComparison {
  const PeriodComparison._();

  const factory PeriodComparison({
    /// Дни выбранного периода, что сравниваются.
    required PeriodRange current,

    /// Столько же первых дней предыдущего периода.
    required PeriodRange previous,
    required int currentMinor,
    required int previousMinor,

    /// Что изменилось: категории с разницей, крупные изменения сверху.
    required List<CategoryChange> changes,
  }) = _PeriodComparison;

  factory PeriodComparison.of(
    Iterable<TransactionListItem> items, {
    required EntryType kind,
    required PeriodRange selected,
    required DateTime today,
    int maxChanges = 4,
  }) {
    final int days = selected.elapsedDays(today);
    final PeriodRange current = selected.firstDays(days);
    final PeriodRange previous = selected.previous.firstDays(days);
    return PeriodComparison(
      current: current,
      previous: previous,
      currentMinor: totalIn(items, kind, current),
      previousMinor: totalIn(items, kind, previous),
      changes: _changes(
        entriesIn(items, kind, current),
        entriesIn(items, kind, previous),
      ).take(maxChanges).toList(),
    );
  }

  int get deltaMinor => currentMinor - previousMinor;

  /// Насколько изменилось, в целых процентах от предыдущего (без знака);
  /// в предыдущем ноль — `null`.
  int? get percent =>
      previousMinor == 0 ? null : wholePercent(deltaMinor, previousMinor);

  ComparisonTrend get trend => deltaMinor > 0
      ? ComparisonTrend.more
      : deltaMinor < 0
      ? ComparisonTrend.less
      : ComparisonTrend.same;

  static List<CategoryChange> _changes(
    Iterable<TransactionListItem> now,
    Iterable<TransactionListItem> before,
  ) {
    final Map<int?, CategoryChange> by = <int?, CategoryChange>{};
    CategoryChange add(TransactionListItem i, {required bool isNow}) {
      final CategoryChange c =
          by[i.categoryId] ??
          CategoryChange(
            categoryId: i.categoryId,
            nameKk: i.categoryNameKk,
            nameRu: i.categoryNameRu,
            iconCodePoint: i.categoryIconCodePoint,
            colorValue: i.categoryColorValue,
          );
      return isNow
          ? c.copyWith(currentMinor: c.currentMinor + i.amountMinor)
          : c.copyWith(previousMinor: c.previousMinor + i.amountMinor);
    }

    for (final TransactionListItem i in now) {
      by[i.categoryId] = add(i, isNow: true);
    }
    for (final TransactionListItem i in before) {
      by[i.categoryId] = add(i, isNow: false);
    }
    return by.values.where((CategoryChange c) => c.deltaMinor != 0).toList()
      ..sort(
        (CategoryChange a, CategoryChange b) =>
            b.deltaMinor.abs().compareTo(a.deltaMinor.abs()),
      );
  }
}

/// Сумма категории в сравниваемые дни выбранного и предыдущего периода.
@freezed
abstract class CategoryChange with _$CategoryChange {
  const CategoryChange._();

  const factory CategoryChange({
    int? categoryId,
    String? nameKk,
    String? nameRu,
    int? iconCodePoint,
    int? colorValue,
    @Default(0) int currentMinor,
    @Default(0) int previousMinor,
  }) = _CategoryChange;

  int get deltaMinor => currentMinor - previousMinor;

  /// Изменение в процентах от прежней суммы (без знака); прежде ноль —
  /// `null`.
  int? get percent =>
      previousMinor == 0 ? null : wholePercent(deltaMinor, previousMinor);

  String? name(String languageCode) => languageCode == 'kk' ? nameKk : nameRu;
}
