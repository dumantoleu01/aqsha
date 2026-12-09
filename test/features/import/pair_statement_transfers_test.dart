import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/import/data/bank_statement_parser.dart';
import 'package:aqsha/features/import/domain/pair_statement_transfers.dart';
import 'package:aqsha/features/import/domain/parsed_entry.dart';
import 'package:aqsha/features/import/domain/parsed_statement.dart';
import 'package:flutter_test/flutter_test.dart';

import 'freedom_cards_test.dart' show threeCards;

void main() {
  ParsedEntry row(
    String description,
    int amount, {
    EntryType type = EntryType.expense,
    int day = 7,
  }) => ParsedEntry(
    date: DateTime(2026, 12, day),
    amountMinor: amount,
    type: type,
    description: description,
  );

  ParsedStatement statement(List<List<ParsedEntry>> cards) => ParsedStatement(
    bank: StatementBank.freedom,
    cards: <StatementCard>[
      for (final (int i, List<ParsedEntry> rows) in cards.indexed)
        StatementCard(lastDigits: '${i + 1}' * 4, entries: rows),
    ],
  );

  ParsedEntry at(ParsedStatement s, StatementRowRef r) =>
      s.cards[r.card].entries[r.row];

  test('выписка трёх карт: 12 пар на 739 000 ₸', () {
    final ParsedStatement s = BankStatementParser().parse(threeCards);
    final List<StatementPair> pairs = pairStatementTransfers(s);
    expect(pairs, hasLength(12));
    expect(
      pairs.fold(
        0,
        (int sum, StatementPair p) => sum + at(s, p.from).amountMinor,
      ),
      73900000,
    );
    for (final StatementPair p in pairs) {
      expect(at(s, p.from).type, EntryType.expense);
      expect(at(s, p.to).type, EntryType.income);
      expect(p.from.card, isNot(p.to.card));
    }
  });

  test('07.12: два пополнения ••1111 с разных карт — пары по сумме', () {
    final ParsedStatement s = statement(<List<ParsedEntry>>[
      <ParsedEntry>[
        row('Между своими счетами', 2000000, type: EntryType.income),
        row('Между своими счетами', 1000000, type: EntryType.income),
      ],
      <ParsedEntry>[row('Между своими счетами', 2000000)],
      <ParsedEntry>[row('Между своими счетами', 1000000)],
    ]);
    expect(pairStatementTransfers(s), <StatementPair>[
      (from: (card: 1, row: 0), to: (card: 0, row: 0)),
      (from: (card: 2, row: 0), to: (card: 0, row: 1)),
    ]);
  });

  test('сначала «между своими» с обеих сторон, потом «похоже»', () {
    final ParsedStatement s = statement(<List<ParsedEntry>>[
      <ParsedEntry>[
        row('Перевод с карты на карту', 500000),
        row('Между своими счетами', 500000),
      ],
      <ParsedEntry>[
        row('Между своими счетами', 500000, type: EntryType.income),
      ],
    ]);
    expect(pairStatementTransfers(s), <StatementPair>[
      (from: (card: 0, row: 1), to: (card: 1, row: 0)),
    ]);
  });

  group('не пара', () {
    void expectNone(List<List<ParsedEntry>> cards) =>
        expect(pairStatementTransfers(statement(cards)), isEmpty);

    test('разные суммы', () {
      expectNone(<List<ParsedEntry>>[
        <ParsedEntry>[row('Между своими счетами', 500000)],
        <ParsedEntry>[
          row('Между своими счетами', 500001, type: EntryType.income),
        ],
      ]);
    });

    test('разные дни', () {
      expectNone(<List<ParsedEntry>>[
        <ParsedEntry>[row('Между своими счетами', 500000, day: 6)],
        <ParsedEntry>[
          row('Между своими счетами', 500000, type: EntryType.income),
        ],
      ]);
    });

    test('обе строки на одной карте', () {
      expectNone(<List<ParsedEntry>>[
        <ParsedEntry>[
          row('Между своими счетами', 500000),
          row('Между своими счетами', 500000, type: EntryType.income),
        ],
      ]);
    });

    test('одна строка не похожа на перевод', () {
      expectNone(<List<ParsedEntry>>[
        <ParsedEntry>[row('MAGNUM ASTANA', 500000)],
        <ParsedEntry>[
          row('Между своими счетами', 500000, type: EntryType.income),
        ],
      ]);
      expectNone(<List<ParsedEntry>>[
        <ParsedEntry>[row('Перевод с карты на карту', 1000000)],
        <ParsedEntry>[row('Айгерім Б.', 1000000, type: EntryType.income)],
      ]);
    });
  });
}
