import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/ledger_day.dart';

part 'day_entries_state.freezed.dart';

@freezed
sealed class DayEntriesState with _$DayEntriesState {
  const factory DayEntriesState.loading() = DayEntriesLoading;

  /// Записи дня (может быть пусто) с итогами.
  const factory DayEntriesState.loaded(LedgerDay day) = DayEntriesLoaded;
}
