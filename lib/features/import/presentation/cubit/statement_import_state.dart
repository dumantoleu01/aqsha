import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../accounts/domain/account.dart';
import '../../../categories/domain/category.dart';
import '../../domain/parsed_statement.dart';
import '../../domain/statement_group.dart';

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

  /// Карты выписки: счёт каждой, строки с галочками и категориями.
  const factory StatementImportState.preview({
    /// Активные счета — куда записать карту.
    required List<Account> accounts,
    required List<Category> categories,
    required StatementBank bank,
    required List<StatementGroup> groups,
    @Default(false) bool importing,
  }) = StatementImportPreview;

  /// Записано [count] операций, создано [accounts] счетов.
  const factory StatementImportState.done(
    int count, {
    @Default(0) int accounts,
  }) = StatementImportDone;
}

extension StatementImportPreviewCount on StatementImportPreview {
  /// Сколько строк запишется: с галочкой и не у «Не импортировать».
  int get includedCount =>
      groups.fold(0, (int sum, StatementGroup g) => sum + g.included.length);
}
