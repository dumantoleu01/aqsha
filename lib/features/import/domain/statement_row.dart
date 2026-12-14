import 'package:freezed_annotation/freezed_annotation.dart';

import 'find_transfer_counterparts.dart';
import 'pair_statement_transfers.dart';
import 'parsed_entry.dart';

part 'statement_row.freezed.dart';

/// Строка предпросмотра выписки: операция, подсказанная категория (или
/// выбранная вручную — [categoryPicked], тогда место запомнится), дубль ли
/// она, стоит ли галочка «импортировать» и вторая сторона перевода между
/// своими картами ([pair]) или запись другого своего счёта, с которой строка
/// станет переводом ([counterpart], пока [linked]). [draftId] — черновик
/// автозаписи, который повторяет строка-дубль: без галочки при записи
/// выписки он подтверждается.
@freezed
abstract class StatementRow with _$StatementRow {
  const factory StatementRow({
    required ParsedEntry entry,
    int? categoryId,
    @Default(false) bool categoryPicked,
    @Default(false) bool isDuplicate,
    @Default(true) bool include,
    StatementRowRef? pair,
    StatementCounterpart? counterpart,
    @Default(true) bool linked,
    int? draftId,
  }) = _StatementRow;
}
