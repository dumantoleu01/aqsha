import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/month_overview.dart';

part 'month_overview_state.freezed.dart';

@freezed
sealed class MonthOverviewState with _$MonthOverviewState {
  const factory MonthOverviewState.loading() = MonthOverviewLoading;
  const factory MonthOverviewState.loaded(MonthOverview overview) =
      MonthOverviewLoaded;
}
