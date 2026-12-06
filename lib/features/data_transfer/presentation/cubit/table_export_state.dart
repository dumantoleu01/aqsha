import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/export_format.dart';
import '../../domain/table_export_period.dart';

part 'table_export_state.freezed.dart';

/// Чем кончилась выгрузка — для сообщения внизу экрана.
enum TableExportOutcome { saved, cancelled, empty, failed }

@freezed
abstract class TableExportState with _$TableExportState {
  const factory TableExportState({
    /// Excel — все данные, CSV — только операции.
    @Default(ExportFormat.xlsx) ExportFormat format,
    @Default(TableExportPeriod.thisYear) TableExportPeriod period,

    /// Свой период: первый и последний день.
    DateTime? customStart,
    DateTime? customEnd,
    @Default(false) bool busy,
    TableExportOutcome? outcome,

    /// Сколько операций сохранено.
    @Default(0) int exported,
  }) = _TableExportState;
}
