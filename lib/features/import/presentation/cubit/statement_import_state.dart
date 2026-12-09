import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../accounts/domain/account.dart';
import '../../../categories/domain/category.dart';
import '../../domain/statement_row.dart';

part 'statement_import_state.freezed.dart';

/// Почему выписку не открыли.
enum StatementImportProblem {
  /// Файл — не PDF.
  notPdf,

  /// Некуда записывать: нет ни одного счёта.
  noAccount,

  /// Окно выбора файла или сам PDF не открылись.
  unreadable,
}

@freezed
sealed class StatementImportState with _$StatementImportState {
  /// «Выбрать PDF» (и что пошло не так в прошлый раз).
  const factory StatementImportState.choose({StatementImportProblem? problem}) =
      StatementImportChoose;

  const factory StatementImportState.reading() = StatementImportReading;

  /// Операций не нашли — показываем текст PDF, чтобы прислать разработчику.
  const factory StatementImportState.unrecognized({required String rawText}) =
      StatementImportUnrecognized;

  /// Строки выписки с галочками и категориями.
  const factory StatementImportState.preview({
    /// Активные счета — куда записать выписку.
    required List<Account> accounts,
    required int accountId,
    required List<Category> categories,
    required List<StatementRow> rows,
    @Default(false) bool importing,
  }) = StatementImportPreview;

  /// Записано [count] операций.
  const factory StatementImportState.done(int count) = StatementImportDone;
}

extension StatementImportPreviewCount on StatementImportPreview {
  /// Сколько строк с галочкой.
  int get includedCount => rows.where((StatementRow r) => r.include).length;
}
