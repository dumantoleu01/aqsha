import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/export_format.dart';
import '../../domain/export_transactions_csv.dart';
import '../../domain/export_workbook.dart';
import '../../domain/table_export_file.dart';
import '../../domain/table_export_period.dart';
import '../../domain/table_file_gateway.dart';
import '../../domain/workbook_labels.dart';
import 'table_export_state.dart';

/// «Данные → Экспорт»: формат (Excel или CSV), период и сохранение файла.
@injectable
class TableExportCubit extends Cubit<TableExportState> {
  TableExportCubit(
    this._csv,
    this._workbook,
    this._files, {
    @ignoreParam DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now,
       super(const TableExportState());

  final ExportTransactionsCsv _csv;
  final ExportWorkbook _workbook;
  final TableFileGateway _files;
  final DateTime Function() _clock;

  DateTime get today => _clock();

  void setFormat(ExportFormat format) =>
      emit(state.copyWith(format: format, outcome: null));

  void setPeriod(TableExportPeriod period) =>
      emit(state.copyWith(period: period, outcome: null));

  /// Свой период: с [start] по [end] включительно.
  void setCustomRange(DateTime start, DateTime end) => emit(
    state.copyWith(
      period: TableExportPeriod.custom,
      customStart: start,
      customEnd: end,
      outcome: null,
    ),
  );

  /// Выгрузить период с подписями [labels] (язык интерфейса). Нет
  /// операций за период — файл не сохраняется и в Excel.
  ///
  /// [share] — не сохранить, а отдать в «Поделиться»; [anchor] — где
  /// кнопка (для iPad).
  Future<void> export(
    WorkbookLabels labels, {
    bool share = false,
    ShareAnchor? anchor,
  }) async {
    if (state.busy) return;
    emit(state.copyWith(busy: true, outcome: null, exported: 0));
    final TableExportRange range = tableExportRange(
      state.period,
      today: _clock(),
      customStart: state.customStart,
      customEnd: state.customEnd,
    );
    final TableExportFile file = switch (state.format) {
      ExportFormat.xlsx => await _workbook(range, labels),
      ExportFormat.csv => await _csv(range, labels.operations),
    };
    if (file.count == 0) {
      emit(state.copyWith(busy: false, outcome: TableExportOutcome.empty));
      return;
    }
    final TableExportOutcome outcome = share
        ? await _share(file, anchor)
        : await _save(file);
    if (isClosed) return;
    emit(
      state.copyWith(
        busy: false,
        outcome: outcome,
        exported: outcome == TableExportOutcome.saved ? file.count : 0,
      ),
    );
  }

  Future<TableExportOutcome> _save(TableExportFile file) async {
    try {
      final bool saved = await _files.save(
        fileName: file.fileName,
        bytes: file.bytes,
      );
      return saved ? TableExportOutcome.saved : TableExportOutcome.cancelled;
    } on TableFileException catch (e) {
      debugPrint('Файл выгрузки не сохранён: $e');
      return TableExportOutcome.failed;
    }
  }

  Future<TableExportOutcome> _share(
    TableExportFile file,
    ShareAnchor? anchor,
  ) async {
    try {
      final bool shared = await _files.share(
        fileName: file.fileName,
        bytes: file.bytes,
        anchor: anchor,
      );
      return shared ? TableExportOutcome.shared : TableExportOutcome.cancelled;
    } on TableFileException catch (e) {
      debugPrint('Файл выгрузки не отправлен: $e');
      return TableExportOutcome.failed;
    }
  }

  /// Сообщение показано.
  void outcomeShown() => emit(state.copyWith(outcome: null));
}
