import 'dart:math' as math;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums.dart';
import '../../transactions/domain/transaction_list_item.dart';
import 'period_range.dart';
import 'period_totals.dart';

part 'period_series.freezed.dart';

/// Сколько столбиков в «Динамике».
const int periodSeriesLength = 6;

/// Сумма за один период ряда.
@freezed
abstract class PeriodTotal with _$PeriodTotal {
  const factory PeriodTotal({
    required PeriodRange range,
    required int totalMinor,
  }) = _PeriodTotal;
}

/// «Динамика»: суммы за [periodSeriesLength] периодов по выбранный
/// включительно (старые слева), среднее по завершённым и прогноз идущего
/// периода по темпу.
@freezed
abstract class PeriodSeries with _$PeriodSeries {
  const PeriodSeries._();

  const factory PeriodSeries({
    required List<PeriodTotal> points,

    /// Среднее по завершённым периодам ряда; таких нет — `null`.
    int? averageMinor,

    /// Выбранный период идёт сейчас и прошла хотя бы четверть его дней:
    /// сумма к концу по нынешнему темпу. Раньше темп ни о чём не говорит
    /// (аренда 1-го числа превратила бы месяц в миллион).
    int? forecastMinor,
  }) = _PeriodSeries;

  factory PeriodSeries.of(
    Iterable<TransactionListItem> items, {
    required EntryType kind,
    required PeriodRange selected,
    required DateTime today,
    int count = periodSeriesLength,
  }) {
    final List<PeriodTotal> points = <PeriodTotal>[
      for (int i = count - 1; i >= 0; i--)
        PeriodTotal(
          range: selected.shift(-i),
          totalMinor: totalIn(items, kind, selected.shift(-i)),
        ),
    ];
    final List<int> done = <int>[
      for (final PeriodTotal p in points)
        if (!today.isBefore(p.range.end)) p.totalMinor,
    ];
    return PeriodSeries(
      points: points,
      averageMinor: done.isEmpty ? null : _roundedAverage(done),
      forecastMinor: _forecast(points.last, today),
    );
  }

  PeriodTotal get selected => points.last;

  /// Верх шкалы столбиков: самая большая сумма или прогноз.
  int get maxMinor => points.fold(
    forecastMinor ?? 0,
    (int max, PeriodTotal p) => math.max(max, p.totalMinor),
  );

  static int _roundedAverage(List<int> values) {
    final int sum = values.fold(0, (int a, int b) => a + b);
    return (sum * 2 + values.length) ~/ (values.length * 2);
  }

  /// Сумма × дней периода ÷ прошедших дней, вниз до тиына.
  static int? _forecast(PeriodTotal current, DateTime today) {
    final PeriodRange range = current.range;
    if (!range.isCurrent(today) || current.totalMinor == 0) return null;
    final int elapsed = range.elapsedDays(today);
    if (elapsed * 4 < range.days) return null;
    return current.totalMinor * range.days ~/ elapsed;
  }
}
