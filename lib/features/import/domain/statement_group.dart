import 'package:freezed_annotation/freezed_annotation.dart';

import 'card_target.dart';
import 'opening_fix.dart';
import 'parsed_statement.dart';
import 'statement_row.dart';

part 'statement_group.freezed.dart';

/// Карта выписки в предпросмотре: куда писать, её строки и поправка
/// начального остатка своего счёта (`null` — не нужна).
@freezed
abstract class StatementGroup with _$StatementGroup {
  const StatementGroup._();

  const factory StatementGroup({
    required StatementCard card,
    required CardTarget target,
    required List<StatementRow> rows,
    OpeningFix? openingFix,
  }) = _StatementGroup;

  bool get skipped => target is SkipCard;

  /// Строки, которые запишутся.
  Iterable<StatementRow> get included => skipped
      ? const <StatementRow>[]
      : rows.where((StatementRow r) => r.include);
}
