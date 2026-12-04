import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../accounts/domain/account.dart';
import '../../../accounts/domain/accounts_repository.dart';
import '../../domain/csv_columns.dart';
import '../../domain/csv_file_gateway.dart';
import '../../domain/csv_import_preview.dart';
import '../../domain/csv_table.dart';
import '../../domain/import_csv_entries.dart';
import '../../domain/preview_csv_import.dart';
import '../csv_labels.dart';
import 'csv_import_state.dart';

/// Импорт CSV: файл → сопоставление колонок → предпросмотр → запись.
/// Предпросмотр пересчитывается при каждой смене поля или счёта;
/// устаревшие ответы отбрасываются.
@injectable
class CsvImportCubit extends Cubit<CsvImportState> {
  CsvImportCubit(
    this._files,
    this._accounts,
    this._preview,
    this._import, {
    @ignoreParam List<List<String>>? aqshaHeaders,
  }) : _aqshaHeaders = aqshaHeaders ?? aqshaCsvHeaderSets(),
       super(const CsvImportState.choose());

  final CsvFileGateway _files;
  final AccountsRepository _accounts;
  final PreviewCsvImport _preview;
  final ImportCsvEntries _import;

  /// Заголовки своего экспорта (ru и kk) — пресет «Aqsha».
  final List<List<String>> _aqshaHeaders;

  /// Номер последнего запроса предпросмотра.
  int _generation = 0;

  Future<void> pick() async {
    emit(const CsvImportState.reading());
    final PickedCsvFile? file;
    try {
      file = await _files.pick();
    } on CsvFileException {
      emit(const CsvImportState.choose(problem: CsvImportProblem.unreadable));
      return;
    }
    if (file == null) {
      emit(const CsvImportState.choose());
      return;
    }
    final CsvTable? table = readCsvTable(file.bytes);
    if (table == null || table.headers.length < 2) {
      emit(const CsvImportState.choose(problem: CsvImportProblem.unreadable));
      return;
    }
    final List<Account> accounts = await _accounts.watchAccounts().first;
    if (accounts.isEmpty) {
      emit(const CsvImportState.choose(problem: CsvImportProblem.noAccount));
      return;
    }
    final CsvColumnGuess guess = guessCsvColumns(
      table.headers,
      aqshaHeaders: _aqshaHeaders,
    );
    _show(
      CsvImportMapping(
        fileName: file.name,
        table: table,
        preset: guess.preset,
        fields: guess.fields,
        accounts: accounts,
        accountId: accounts.first.id,
      ),
    );
  }

  /// Колонка [column] → поле [field]; если поле было у другой колонки, та
  /// становится «Не импортировать».
  void setField(int column, CsvField field) {
    final CsvImportState s = state;
    if (s is! CsvImportMapping) return;
    _show(
      s.copyWith(
        fields: <CsvField>[
          for (final (int i, CsvField f) in s.fields.indexed)
            if (i == column)
              field
            else if (field != CsvField.skip && f == field)
              CsvField.skip
            else
              f,
        ],
        preview: null,
      ),
    );
  }

  /// Счёт для строк без своего счёта.
  void setAccount(int accountId) {
    final CsvImportState s = state;
    if (s is! CsvImportMapping) return;
    _show(s.copyWith(accountId: accountId, preview: null));
  }

  Future<void> importAll() async {
    final CsvImportState s = state;
    if (s is! CsvImportMapping || s.importing) return;
    final CsvImportPreview? preview = s.preview;
    if (preview == null || preview.toImport.isEmpty) return;
    emit(s.copyWith(importing: true));
    final int count = await _import(preview);
    if (!isClosed) emit(CsvImportState.done(count));
  }

  void _show(CsvImportMapping s) {
    emit(s);
    _refresh(s);
  }

  Future<void> _refresh(CsvImportMapping s) async {
    final int generation = ++_generation;
    if (!s.ready) return;
    final CsvImportPreview preview = await _preview(
      table: s.table,
      fields: s.fields,
      defaultAccountId: s.accountId,
    );
    final CsvImportState current = state;
    if (isClosed || generation != _generation) return;
    if (current is! CsvImportMapping) return;
    emit(current.copyWith(preview: preview));
  }
}
