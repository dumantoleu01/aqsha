import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/csv_export_period.dart';

part 'csv_export_state.freezed.dart';

/// Чем кончилась выгрузка — для сообщения внизу экрана.
enum CsvExportOutcome { saved, cancelled, empty, failed }

@freezed
abstract class CsvExportState with _$CsvExportState {
  const factory CsvExportState({
    @Default(CsvExportPeriod.thisYear) CsvExportPeriod period,

    /// Свой период: первый и последний день.
    DateTime? customStart,
    DateTime? customEnd,
    @Default(false) bool busy,
    CsvExportOutcome? outcome,

    /// Сколько операций сохранено.
    @Default(0) int exported,
  }) = _CsvExportState;
}
