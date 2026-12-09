import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../accounts/domain/account.dart';
import '../../../accounts/domain/accounts_repository.dart';
import '../../../categories/domain/categories_repository.dart';
import '../../../categories/domain/category.dart';
import '../../domain/build_statement_batch.dart';
import '../../domain/card_target.dart';
import '../../domain/pdf_signature.dart';
import '../../domain/preview_statement_import.dart';
import '../../domain/statement_file_gateway.dart';
import '../../domain/statement_group.dart';
import '../../domain/statement_import_store.dart';
import '../../domain/statement_row.dart';
import '../../domain/statement_text_reader.dart';
import 'statement_import_state.dart';

/// Импорт PDF-выписки банка: файл → карты со счётом и строками → запись
/// одной транзакцией (новые счета — вместе с операциями).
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
    final StatementPreviewData data = await _preview(
      text,
      categories: categories,
      accounts: accounts,
    );
    if (data.groups.isEmpty) {
      _emit(StatementImportState.unrecognized(rawText: text));
      return;
    }
    _emit(
      StatementImportState.preview(
        accounts: accounts,
        categories: categories,
        bank: data.bank,
        groups: data.groups,
      ),
    );
  }

  /// Куда записать карту [card]: свой счёт, новый или никуда.
  void setCardTarget(int card, CardTarget target) =>
      _updateGroup(card, (StatementGroup g) => g.copyWith(target: target));

  void setIncluded(int card, int row, bool include) =>
      _updateRow(card, row, (StatementRow r) => r.copyWith(include: include));

  void setCategory(int card, int row, int? categoryId) => _updateRow(
    card,
    row,
    (StatementRow r) => r.copyWith(categoryId: categoryId),
  );

  Future<void> importAll() async {
    final StatementImportState s = state;
    if (s is! StatementImportPreview || s.importing) return;
    if (s.includedCount == 0) return;
    emit(s.copyWith(importing: true));
    final StatementImportBatch batch = buildStatementBatch(
      s.groups,
      s.accounts,
    );
    final int count = await _store.save(batch);
    _emit(StatementImportState.done(count, accounts: batch.accounts.length));
  }

  void _updateRow(
    int card,
    int row,
    StatementRow Function(StatementRow) change,
  ) => _updateGroup(
    card,
    (StatementGroup g) => g.copyWith(
      rows: <StatementRow>[
        for (final (int i, StatementRow r) in g.rows.indexed)
          i == row ? change(r) : r,
      ],
    ),
  );

  void _updateGroup(int card, StatementGroup Function(StatementGroup) change) {
    final StatementImportState s = state;
    if (s is! StatementImportPreview || s.importing) return;
    emit(
      s.copyWith(
        groups: <StatementGroup>[
          for (final (int i, StatementGroup g) in s.groups.indexed)
            i == card ? change(g) : g,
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
