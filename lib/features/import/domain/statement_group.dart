import 'package:freezed_annotation/freezed_annotation.dart';

import 'card_target.dart';
import 'parsed_statement.dart';
import 'statement_row.dart';

part 'statement_group.freezed.dart';

/// Карта выписки в предпросмотре: куда писать и её строки.
@freezed
abstract class StatementGroup with _$StatementGroup {
  const StatementGroup._();

  const factory StatementGroup({
    required StatementCard card,
    required CardTarget target,
    required List<StatementRow> rows,
  }) = _StatementGroup;

  bool get skipped => target is SkipCard;

  /// Строки, которые запишутся.
  Iterable<StatementRow> get included => skipped
      ? const <StatementRow>[]
      : rows.where((StatementRow r) => r.include);
}
