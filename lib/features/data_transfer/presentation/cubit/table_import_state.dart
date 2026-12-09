import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../accounts/domain/account.dart';
import '../../domain/table_columns.dart';
import '../../domain/table_import_preview.dart';
import '../../domain/import_table.dart';

part 'table_import_state.freezed.dart';

/// Почему файл не открыли.
enum TableImportProblem {
  /// Не таблица с заголовками.
  unreadable,

  /// Некуда записывать: нет ни одного счёта.
  noAccount,

  /// Старый Excel (.xls) — пересохранить как .xlsx.
  legacyXls,

  /// Книга Excel с паролем.
  encrypted,

  /// Больше пределов чтения (20 МБ, 100 000 строк).
  tooLarge,
}

@freezed
sealed class TableImportState with _$TableImportState {
  /// «Выбрать файл» (и что пошло не так в прошлый раз).
  const factory TableImportState.choose({TableImportProblem? problem}) =
      TableImportChoose;

  const factory TableImportState.reading() = TableImportReading;

  /// Сопоставление колонок и предпросмотр.
  const factory TableImportState.mapping({
    required String fileName,
    required ImportTable table,
    required TablePreset preset,
    required List<TableField> fields,

    /// Активные счета — для «Счёта по умолчанию».
    required List<Account> accounts,
    required int accountId,

    /// `null` — считается или не хватает даты и суммы.
    TableImportPreview? preview,
    @Default(false) bool importing,
  }) = TableImportMapping;

  /// Записано [count] операций.
  const factory TableImportState.done(int count) = TableImportDone;

  /// Выбрали PDF-выписку банка — её разбирает импорт выписки.
  const factory TableImportState.statement({
    required String fileName,
    required Uint8List bytes,
  }) = TableImportStatement;
}

extension TableImportMappingReady on TableImportMapping {
  /// Выбраны колонки даты и суммы.
  bool get ready => hasRequiredTableFields(fields);
}
