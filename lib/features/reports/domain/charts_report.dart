import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums.dart';
import '../../transactions/domain/transaction_list_item.dart';
import 'category_breakdown.dart';
import 'period_comparison.dart';
import 'period_range.dart';
import 'period_series.dart';

part 'charts_report.freezed.dart';

/// «Графики» выбранного периода: структура по категориям (пончик и
/// рейтинг), «Динамика» по периодам и сравнение с предыдущим.
@freezed
abstract class ChartsReport with _$ChartsReport {
  const ChartsReport._();

  const factory ChartsReport({
    required CategoryBreakdown breakdown,
    required PeriodSeries series,
    required PeriodComparison comparison,
  }) = _ChartsReport;

  factory ChartsReport.of(
    Iterable<TransactionListItem> items, {
    required EntryType kind,
    required PeriodRange selected,
    required DateTime today,
  }) => ChartsReport(
    breakdown: CategoryBreakdown.of(items, kind: kind, range: selected),
    series: PeriodSeries.of(
      items,
      kind: kind,
      selected: selected,
      today: today,
    ),
    comparison: PeriodComparison.of(
      items,
      kind: kind,
      selected: selected,
      today: today,
    ),
  );

  /// Сумма за весь выбранный период.
  int get totalMinor => breakdown.totalMinor;
}
