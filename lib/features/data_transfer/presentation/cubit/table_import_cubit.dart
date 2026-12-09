import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../accounts/domain/account.dart';
import '../../../accounts/domain/accounts_repository.dart';
import '../../../import/domain/pdf_signature.dart';
import '../../../../core/ui/category_visuals.dart';
import '../../../../core/xlsx/xlsx_exception.dart';
import '../../domain/import_table.dart';
import '../../domain/import_table_entries.dart';
import '../../domain/preview_table_import.dart';
import '../../domain/table_columns.dart';
import '../../domain/table_file_gateway.dart';
import '../../domain/table_file_reader.dart';
import '../../domain/table_import_store.dart';
import '../../domain/table_import_preview.dart';
import '../../domain/workbook_extras.dart';
import '../../domain/workbook_extras_reader.dart';
import '../../domain/workbook_labels.dart';
import '../../domain/xlsx_import_table.dart';
import '../table_labels.dart';
import '../workbook_label_texts.dart';
import 'table_import_state.dart';

/// Импорт Excel (.xlsx) или CSV: файл → сопоставление колонок →
/// предпросмотр → запись.
/// Предпросмотр пересчитывается при каждой смене поля или счёта;
/// устаревшие ответы отбрасываются.
@injectable
class TableImportCubit extends Cubit<TableImportState> {
  TableImportCubit(
    this._files,
    this._accounts,
    this._preview,
    this._import, {
    @ignoreParam List<List<String>>? aqshaHeaders,
    @ignoreParam List<OperationSheet>? operationSheets,
    @ignoreParam XlsxDecode? decode,
    @ignoreParam WorkbookLabels Function(String languageCode)? labelsFor,
  }) : _aqshaHeaders = aqshaHeaders ?? aqshaHeaderSets(),
       _operationSheets = operationSheets ?? operationSheetsOf(),
       _decode = decode ?? decodeXlsxInIsolate,
       _labelsFor = labelsFor ?? workbookLabelsFor,
       super(const TableImportState.choose());

  final TableFileGateway _files;
  final AccountsRepository _accounts;
  final PreviewTableImport _preview;
  final ImportTableEntries _import;

  /// Заголовки своего экспорта (ru и kk) — пресет «Aqsha».
  final List<List<String>> _aqshaHeaders;

  /// Имена листа «Операции» на ru и kk — его ищем в книге первым.
  final List<OperationSheet> _operationSheets;
  final XlsxDecode _decode;
  final WorkbookLabels Function(String languageCode) _labelsFor;

  /// Счета и категории своей книги; чужой файл — `null`.
  WorkbookExtras? _extras;

  /// Номер последнего запроса предпросмотра.
  int _generation = 0;

  Future<void> pick() async {
    emit(const TableImportState.reading());
    final PickedTableFile? file;
    try {
      file = await _files.pick();
    } on TableFileException {
      emit(
        const TableImportState.choose(problem: TableImportProblem.unreadable),
      );
      return;
    }
    if (file == null) {
      emit(const TableImportState.choose());
      return;
    }
    if (looksLikePdf(file.bytes)) {
      emit(TableImportState.statement(fileName: file.name, bytes: file.bytes));
      return;
    }
    final TableFileContent? content;
    try {
      content = await readTableFile(
        file.bytes,
        operationSheets: _operationSheets,
        decode: _decode,
      );
    } on XlsxException catch (e) {
      if (!isClosed) {
        emit(TableImportState.choose(problem: _problem(e.problem)));
      }
      return;
    }
    if (isClosed) return;
    final ImportTable? table = content?.table;
    if (table == null || table.headers.length < 2) {
      emit(
        const TableImportState.choose(problem: TableImportProblem.unreadable),
      );
      return;
    }
    _extras = readOwnWorkbook(
      content?.book,
      _labelsFor,
      knownIcons: <int>{for (final i in CategoryVisuals.icons) i.codePoint},
    );
    final List<Account> existing = await _accounts.watchAccounts().first;
    // Пустая база и своя книга — счёт по умолчанию из книги.
    final List<Account> accounts = existing.isNotEmpty
        ? existing
        : <Account>[
            for (final PlannedAccount a
                in _extras?.accounts ?? <PlannedAccount>[])
              if (!a.archived) plannedAccountRow(a),
          ];
    if (accounts.isEmpty) {
      emit(
        const TableImportState.choose(problem: TableImportProblem.noAccount),
      );
      return;
    }
    final TableColumnGuess guess = guessTableColumns(
      table.headers,
      aqshaHeaders: _aqshaHeaders,
    );
    _show(
      TableImportMapping(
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
  void setField(int column, TableField field) {
    final TableImportState s = state;
    if (s is! TableImportMapping) return;
    _show(
      s.copyWith(
        fields: <TableField>[
          for (final (int i, TableField f) in s.fields.indexed)
            if (i == column)
              field
            else if (field != TableField.skip && f == field)
              TableField.skip
            else
              f,
        ],
        preview: null,
      ),
    );
  }

  /// Счёт для строк без своего счёта.
  void setAccount(int accountId) {
    final TableImportState s = state;
    if (s is! TableImportMapping) return;
    _show(s.copyWith(accountId: accountId, preview: null));
  }

  Future<void> importAll() async {
    final TableImportState s = state;
    if (s is! TableImportMapping || s.importing) return;
    final TableImportPreview? preview = s.preview;
    if (preview == null || preview.toImport.isEmpty) return;
    emit(s.copyWith(importing: true));
    final int count = await _import(preview);
    if (!isClosed) emit(TableImportState.done(count));
  }

  void _show(TableImportMapping s) {
    emit(s);
    _refresh(s);
  }

  Future<void> _refresh(TableImportMapping s) async {
    final int generation = ++_generation;
    if (!s.ready) return;
    final TableImportPreview preview = await _preview(
      table: s.table,
      fields: s.fields,
      defaultAccountId: s.accountId,
      extras: _extras,
    );
    final TableImportState current = state;
    if (isClosed || generation != _generation) return;
    if (current is! TableImportMapping) return;
    emit(current.copyWith(preview: preview));
  }

  static TableImportProblem _problem(XlsxProblem p) => switch (p) {
    XlsxProblem.notXlsx => TableImportProblem.unreadable,
    XlsxProblem.legacyXls => TableImportProblem.legacyXls,
    XlsxProblem.encrypted => TableImportProblem.encrypted,
    XlsxProblem.tooLarge => TableImportProblem.tooLarge,
  };
}
