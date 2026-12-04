import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/year_stats.dart';

part 'year_stats_state.freezed.dart';

/// «Статистика»: год (◂ 2026 ▸) и его месяцы.
@freezed
abstract class YearStatsState with _$YearStatsState {
  const YearStatsState._();

  const factory YearStatsState({
    required int year,
    required DateTime today,

    /// Месяцы года и итог; `null` — ещё считается.
    YearStats? stats,
  }) = _YearStatsState;

  /// Можно на год вперёд: этот год — не текущий.
  bool get canGoNext => year < today.year;
}
