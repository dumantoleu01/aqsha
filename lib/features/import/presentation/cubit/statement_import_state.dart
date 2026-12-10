import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../accounts/domain/account.dart';
import '../../../categories/domain/category.dart';
import '../../domain/build_statement_batch.dart';
import '../../domain/parsed_statement.dart';
import '../../domain/statement_group.dart';
import '../../domain/statement_import_store.dart';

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

  /// Записано [count] операций и [transfers] переводов, создано
  /// [accounts] счетов, поправлено [openings] начальных остатков.
  const factory StatementImportState.done(
    int count, {
    @Default(0) int transfers,
    @Default(0) int accounts,
    @Default(0) int openings,
  }) = StatementImportDone;
}

extension StatementImportPreviewCount on StatementImportPreview {
  /// Что запишется сейчас: операции и переводы.
  StatementImportBatch get batch => buildStatementBatch(groups, accounts);

  /// Сколько записей появится или станет переводом: операции и переводы
  /// (перевод — одна запись на две строки).
  int get includedCount {
    final StatementImportBatch b = batch;
    return b.entries.length + b.links.length;
  }
}
