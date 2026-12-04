import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/csv_export.dart';
import '../../domain/csv_export_period.dart';
import '../../domain/csv_file_gateway.dart';
import '../../domain/export_transactions_csv.dart';
import 'csv_export_state.dart';

/// «Данные → Экспорт в CSV»: период и сохранение файла.
@injectable
class CsvExportCubit extends Cubit<CsvExportState> {
  CsvExportCubit(
    this._export,
    this._files, {
    @ignoreParam DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now,
       super(const CsvExportState());

  final ExportTransactionsCsv _export;
  final CsvFileGateway _files;
  final DateTime Function() _clock;

  DateTime get today => _clock();

  void setPeriod(CsvExportPeriod period) =>
      emit(state.copyWith(period: period, outcome: null));

  /// Свой период: с [start] по [end] включительно.
  void setCustomRange(DateTime start, DateTime end) => emit(
    state.copyWith(
      period: CsvExportPeriod.custom,
      customStart: start,
      customEnd: end,
      outcome: null,
    ),
  );

  /// Выгрузить период с подписями [labels] (язык интерфейса).
  Future<void> export(CsvExportLabels labels) async {
    if (state.busy) return;
    emit(state.copyWith(busy: true, outcome: null, exported: 0));
    final CsvExportRange range = csvExportRange(
      state.period,
      today: _clock(),
      customStart: state.customStart,
      customEnd: state.customEnd,
    );
    final CsvExportFile file = await _export(range, labels);
    if (file.count == 0) {
      emit(state.copyWith(busy: false, outcome: CsvExportOutcome.empty));
      return;
    }
    final CsvExportOutcome outcome = await _save(file);
    if (isClosed) return;
    emit(
      state.copyWith(
        busy: false,
        outcome: outcome,
        exported: outcome == CsvExportOutcome.saved ? file.count : 0,
      ),
    );
  }

  Future<CsvExportOutcome> _save(CsvExportFile file) async {
    try {
      final bool saved = await _files.save(
        fileName: file.fileName,
        bytes: file.bytes,
      );
      return saved ? CsvExportOutcome.saved : CsvExportOutcome.cancelled;
    } on CsvFileException catch (e) {
      debugPrint('CSV не сохранён: $e');
      return CsvExportOutcome.failed;
    }
  }

  /// Сообщение показано.
  void outcomeShown() => emit(state.copyWith(outcome: null));
}
