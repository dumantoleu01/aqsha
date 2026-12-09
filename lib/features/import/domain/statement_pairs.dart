import 'card_target.dart';
import 'pair_statement_transfers.dart';
import 'statement_group.dart';
import 'statement_row.dart';
import 'transfer_words.dart';

/// Вторая сторона перевода строки [ref], если пара действует: обе карты
/// пишутся, и в разные счета. Иначе — `null`.
StatementRowRef? activePartner(
  List<StatementGroup> groups,
  StatementRowRef ref,
) {
  final StatementRowRef? pair = groups[ref.card].rows[ref.row].pair;
  if (pair == null) return null;
  final CardTarget a = groups[ref.card].target;
  final CardTarget b = groups[pair.card].target;
  if (a is SkipCard || b is SkipCard) return null;
  if (a is ExistingCardAccount && a == b) return null;
  return pair;
}

/// Галочки после разбора, смены дублей или счёта карты. Строке, у которой
/// поменялись дубль, запись на другом счёте или действие пары (или всем, если [before] нет), —
/// галочка по умолчанию: дубль — нет; есть запись на другом счёте — да;
/// действующая пара — да, если и вторая сторона не дубль; свой перевод без
/// пары — нет; остальное — да.
List<StatementGroup> settleIncludes(
  List<StatementGroup> groups, {
  List<StatementGroup>? before,
}) => <StatementGroup>[
  for (final (int card, StatementGroup g) in groups.indexed)
    g.copyWith(
      rows: <StatementRow>[
        for (final (int row, StatementRow r) in g.rows.indexed)
          _changed(groups, before, (card: card, row: row))
              ? r.copyWith(include: _default(groups, (card: card, row: row)))
              : r,
      ],
    ),
];

bool _changed(
  List<StatementGroup> groups,
  List<StatementGroup>? before,
  StatementRowRef ref,
) {
  if (before == null) return true;
  final StatementRow was = before[ref.card].rows[ref.row];
  final StatementRow now = groups[ref.card].rows[ref.row];
  return was.isDuplicate != now.isDuplicate ||
      was.counterpart != now.counterpart ||
      (activePartner(before, ref) == null) !=
          (activePartner(groups, ref) == null);
}

bool _default(List<StatementGroup> groups, StatementRowRef ref) {
  final StatementRow r = groups[ref.card].rows[ref.row];
  if (r.isDuplicate) return false;
  if (r.counterpart != null) return true;
  final StatementRowRef? partner = activePartner(groups, ref);
  if (partner != null) {
    return !groups[partner.card].rows[partner.row].isDuplicate;
  }
  return !isOwnTransfer(r.entry);
}
