import 'package:freezed_annotation/freezed_annotation.dart';

import 'parsed_entry.dart';

part 'statement_row.freezed.dart';

/// Строка предпросмотра выписки: операция, подсказанная категория, дубль ли
/// она и стоит ли галочка «импортировать».
@freezed
abstract class StatementRow with _$StatementRow {
  const factory StatementRow({
    required ParsedEntry entry,
    int? categoryId,
    @Default(false) bool isDuplicate,
    @Default(true) bool include,
  }) = _StatementRow;
}
