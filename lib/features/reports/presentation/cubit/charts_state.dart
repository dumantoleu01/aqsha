import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/enums.dart';
import '../../domain/charts_report.dart';
import '../../domain/period_range.dart';

part 'charts_state.freezed.dart';

/// Сколько периодов во вкладках над пончиком.
const int periodStripLength = 12;

/// «Графики»: расходы или доходы, выбранный период и отчёт по нему.
@freezed
abstract class ChartsState with _$ChartsState {
  const ChartsState._();

  const factory ChartsState({
    @Default(EntryType.expense) EntryType kind,
    required PeriodRange selected,

    /// Сегодня — граница «будущих» периодов, темпа и прогноза.
    required DateTime today,

    /// Отчёт выбранного периода; `null` — ещё считается.
    ChartsReport? report,
  }) = _ChartsState;

  /// Сначала — этот месяц.
  factory ChartsState.initial(DateTime today) => ChartsState(
    selected: PeriodRange.of(PeriodType.month, today),
    today: today,
  );

  PeriodType get periodType => selected.type;

  /// Вкладки периодов: последние [periodStripLength] периодов типа, старые
  /// слева, текущий — справа; у своего периода — только он.
  List<PeriodRange> get strip => periodType == PeriodType.custom
      ? <PeriodRange>[selected]
      : PeriodRange.recent(periodType, today: today, count: periodStripLength);
}
