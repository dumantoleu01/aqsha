import 'package:freezed_annotation/freezed_annotation.dart';

import 'pair_statement_transfers.dart';
import 'parsed_entry.dart';

part 'statement_row.freezed.dart';

/// Строка предпросмотра выписки: операция, подсказанная категория, дубль ли
/// она, стоит ли галочка «импортировать» и вторая сторона перевода между
/// своими картами ([pair]).
@freezed
abstract class StatementRow with _$StatementRow {
  const factory StatementRow({
    required ParsedEntry entry,
    int? categoryId,
    @Default(false) bool isDuplicate,
    @Default(true) bool include,
    StatementRowRef? pair,
  }) = _StatementRow;
}
