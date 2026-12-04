import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums.dart';
import '../../../core/money/money.dart';

part 'budget_progress.freezed.dart';

/// Бюджет вместе с потраченной суммой за его текущий период. Без категории
/// — общий бюджет месяца: в нём все расходы месяца.
@freezed
abstract class BudgetProgress with _$BudgetProgress {
  const BudgetProgress._();

  const factory BudgetProgress({
    required int id,

    /// Категория; `null` — общий бюджет месяца.
    int? categoryId,
    required BudgetPeriod period,
    required int limitMinor,
    required int spentMinor,
    String? categoryNameKk,
    String? categoryNameRu,
    int? iconCodePoint,
    int? colorValue,
  }) = _BudgetProgress;

  Money get limit => Money(limitMinor);
  Money get spent => Money(spentMinor);
  Money get remaining => Money(limitMinor - spentMinor);

  double get ratio => limitMinor == 0 ? 0 : spentMinor / limitMinor;
  bool get isOver => spentMinor > limitMinor;

  /// Общий бюджет месяца (на все расходы, без категории).
  bool get isOverall => categoryId == null;

  /// Где на полосе риска темпа к концу дня [today]: доля прошедших дней
  /// месяца (у недельного — недели с понедельника), 0…1.
  double paceShare(DateTime today) => switch (period) {
    BudgetPeriod.month =>
      today.day / DateTime(today.year, today.month + 1, 0).day,
    BudgetPeriod.week => today.weekday / 7,
  };

  String categoryName(String languageCode) =>
      (languageCode == 'kk' ? categoryNameKk : categoryNameRu) ?? '—';
}
