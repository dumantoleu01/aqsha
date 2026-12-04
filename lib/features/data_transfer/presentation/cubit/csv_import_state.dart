import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../accounts/domain/account.dart';
import '../../domain/csv_columns.dart';
import '../../domain/csv_import_preview.dart';
import '../../domain/csv_table.dart';

part 'csv_import_state.freezed.dart';

/// Почему файл не открыли.
enum CsvImportProblem {
  /// Не таблица с заголовками.
  unreadable,

  /// Некуда записывать: нет ни одного счёта.
  noAccount,
}

@freezed
sealed class CsvImportState with _$CsvImportState {
  /// «Выбрать файл» (и что пошло не так в прошлый раз).
  const factory CsvImportState.choose({CsvImportProblem? problem}) =
      CsvImportChoose;

  const factory CsvImportState.reading() = CsvImportReading;

  /// Сопоставление колонок и предпросмотр.
  const factory CsvImportState.mapping({
    required String fileName,
    required CsvTable table,
    required CsvPreset preset,
    required List<CsvField> fields,

    /// Активные счета — для «Счёта по умолчанию».
    required List<Account> accounts,
    required int accountId,

    /// `null` — считается или не хватает даты и суммы.
    CsvImportPreview? preview,
    @Default(false) bool importing,
  }) = CsvImportMapping;

  /// Записано [count] операций.
  const factory CsvImportState.done(int count) = CsvImportDone;
}

extension CsvImportMappingReady on CsvImportMapping {
  /// Выбраны колонки даты и суммы.
  bool get ready => hasRequiredCsvFields(fields);
}
