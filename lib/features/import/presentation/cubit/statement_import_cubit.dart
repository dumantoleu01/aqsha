import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../accounts/domain/account.dart';
import '../../../accounts/domain/accounts_repository.dart';
import '../../../categories/domain/categories_repository.dart';
import '../../../categories/domain/category.dart';
import '../../domain/pdf_signature.dart';
import '../../domain/preview_statement_import.dart';
import '../../domain/statement_file_gateway.dart';
import '../../domain/statement_import_store.dart';
import '../../domain/statement_row.dart';
import '../../domain/statement_text_reader.dart';
import 'statement_import_state.dart';

/// Импорт PDF-выписки банка: файл → строки с галочками и категориями →
/// запись одной транзакцией.
@injectable
class StatementImportCubit extends Cubit<StatementImportState> {
  StatementImportCubit(
    this._files,
    this._reader,
    this._preview,
    this._accounts,
    this._categories,
    this._store,
  ) : super(const StatementImportState.choose());

  final StatementFileGateway _files;
  final StatementTextReader _reader;
  final PreviewStatementImport _preview;
  final AccountsRepository _accounts;
  final CategoriesRepository _categories;
  final StatementImportStore _store;

  Future<void> pick() async {
    emit(const StatementImportState.reading());
    final Uint8List? bytes;
    try {
      bytes = await _files.pick();
    } on StatementFileException {
      _fail(StatementImportProblem.unreadable);
      return;
    }
    if (bytes == null) {
      _emit(const StatementImportState.choose());
      return;
    }
    await _read(bytes);
  }

  /// PDF уже выбран (в «Данные → Импорт») — сразу разбираем.
  Future<void> open(Uint8List bytes) async {
    emit(const StatementImportState.reading());
    await _read(bytes);
  }

  Future<void> _read(Uint8List bytes) async {
    if (!looksLikePdf(bytes)) return _fail(StatementImportProblem.notPdf);
    final List<Account> accounts = await _accounts.watchAccounts().first;
    if (accounts.isEmpty) return _fail(StatementImportProblem.noAccount);
    final String text;
    try {
      text = _reader.extractFromPdf(bytes);
    } on StatementTextException {
      return _fail(StatementImportProblem.unreadable);
    }
    final List<Category> categories = await _categories.watchCategories().first;
    final List<StatementRow> rows = await _preview(text, categories);
    if (rows.isEmpty) {
      _emit(StatementImportState.unrecognized(rawText: text));
      return;
    }
    _emit(
      StatementImportState.preview(
        accounts: accounts,
        accountId: accounts.first.id,
        categories: categories,
        rows: rows,
      ),
    );
  }

  void setAccount(int accountId) {
    final StatementImportState s = state;
    if (s is! StatementImportPreview || s.importing) return;
    emit(s.copyWith(accountId: accountId));
  }

  void setIncluded(int index, bool include) =>
      _updateRow(index, (StatementRow r) => r.copyWith(include: include));

  void setCategory(int index, int? categoryId) =>
      _updateRow(index, (StatementRow r) => r.copyWith(categoryId: categoryId));

  Future<void> importAll() async {
    final StatementImportState s = state;
    if (s is! StatementImportPreview || s.importing) return;
    if (s.includedCount == 0) return;
    emit(s.copyWith(importing: true));
    final int count = await _store.save(<StatementImportEntry>[
      for (final StatementRow r in s.rows)
        if (r.include)
          StatementImportEntry(
            accountId: s.accountId,
            categoryId: r.categoryId,
            entry: r.entry,
          ),
    ]);
    _emit(StatementImportState.done(count));
  }

  void _updateRow(int index, StatementRow Function(StatementRow) change) {
    final StatementImportState s = state;
    if (s is! StatementImportPreview || s.importing) return;
    emit(
      s.copyWith(
        rows: <StatementRow>[
          for (final (int i, StatementRow r) in s.rows.indexed)
            i == index ? change(r) : r,
        ],
      ),
    );
  }

  void _fail(StatementImportProblem problem) =>
      _emit(StatementImportState.choose(problem: problem));

  void _emit(StatementImportState s) {
    if (!isClosed) emit(s);
  }
}
