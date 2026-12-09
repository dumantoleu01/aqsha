import '../../../core/enums.dart';
import 'parsed_entry.dart';
import 'parsed_statement.dart';
import 'transfer_words.dart';

/// Строка выписки: номер карты и номер строки в ней.
typedef StatementRowRef = ({int card, int row});

/// Перевод между своими картами одной выписки: списание [from] и
/// пополнение [to].
typedef StatementPair = ({StatementRowRef from, StatementRowRef to});

/// Пары «списание на одной карте + пополнение на другой»: тот же день, та
/// же сумма, обе строки похожи на перевод. Сначала пары, где обе строки —
/// «между своими», потом остальные; каждая строка — только в одной паре.
List<StatementPair> pairStatementTransfers(ParsedStatement statement) {
  final List<StatementPair> pairs = <StatementPair>[];
  final Set<StatementRowRef> used = <StatementRowRef>{};
  for (final bool Function(ParsedEntry) words in <bool Function(ParsedEntry)>[
    isOwnTransfer,
    looksLikeTransfer,
  ]) {
    final List<StatementRowRef> incoming = _rows(
      statement,
      EntryType.income,
      words,
      used,
    );
    for (final StatementRowRef from in _rows(
      statement,
      EntryType.expense,
      words,
      used,
    )) {
      final ParsedEntry out = _entry(statement, from);
      final int i = incoming.indexWhere(
        (StatementRowRef to) =>
            to.card != from.card && _same(out, _entry(statement, to)),
      );
      if (i < 0) continue;
      final StatementRowRef to = incoming.removeAt(i);
      used.addAll(<StatementRowRef>[from, to]);
      pairs.add((from: from, to: to));
    }
  }
  return pairs;
}

List<StatementRowRef> _rows(
  ParsedStatement statement,
  EntryType type,
  bool Function(ParsedEntry) words,
  Set<StatementRowRef> used,
) => <StatementRowRef>[
  for (final (int card, StatementCard c) in statement.cards.indexed)
    for (final (int row, ParsedEntry e) in c.entries.indexed)
      if (e.type == type && words(e) && !used.contains((card: card, row: row)))
        (card: card, row: row),
];

ParsedEntry _entry(ParsedStatement s, StatementRowRef r) =>
    s.cards[r.card].entries[r.row];

bool _same(ParsedEntry a, ParsedEntry b) =>
    a.amountMinor == b.amountMinor &&
    a.date.year == b.date.year &&
    a.date.month == b.date.month &&
    a.date.day == b.date.day;
