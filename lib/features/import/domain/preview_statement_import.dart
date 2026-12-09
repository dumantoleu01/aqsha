import 'package:injectable/injectable.dart';

import '../../accounts/domain/account.dart';
import '../../categories/domain/category.dart';
import 'card_target.dart';
import 'category_matcher.dart';
import 'find_import_duplicates.dart';
import 'match_statement_cards.dart';
import 'pair_statement_transfers.dart';
import 'parsed_entry.dart';
import 'parsed_statement.dart';
import 'statement_group.dart';
import 'statement_pairs.dart';
import 'statement_parser.dart';
import 'statement_row.dart';

/// Предпросмотр выписки: банк и карты со счётом и строками.
typedef StatementPreviewData = ({
  StatementBank bank,
  List<StatementGroup> groups,
});

/// Текст выписки → карты со строками: счёт карты по последним цифрам,
/// категория по словам из описания, переводы между своими картами, дубли
/// того, что уже в базе. Дубли и свои переводы без пары — без галочки.
@lazySingleton
class PreviewStatementImport {
  PreviewStatementImport(this._parser, this._duplicates);

  final StatementParser _parser;
  final FindImportDuplicates _duplicates;

  Future<StatementPreviewData> call(
    String text, {
    required List<Category> categories,
    required List<Account> accounts,
  }) async {
    final ParsedStatement parsed = _parser.parse(text);
    final List<CardTarget> matched = matchStatementCards(
      parsed,
      accounts,
      accounts.first.id,
    );
    final List<int> kept = <int>[
      for (final (int i, StatementCard c) in parsed.cards.indexed)
        if (c.entries.isNotEmpty) i,
    ];
    final ParsedStatement statement = parsed.copyWith(
      cards: <StatementCard>[for (final int i in kept) parsed.cards[i]],
    );
    final Map<StatementRowRef, StatementRowRef> partner =
        <StatementRowRef, StatementRowRef>{
          for (final StatementPair p in pairStatementTransfers(statement)) ...{
            p.from: p.to,
            p.to: p.from,
          },
        };
    final List<StatementGroup> groups = <StatementGroup>[
      for (final (int card, StatementCard c) in statement.cards.indexed)
        StatementGroup(
          card: c,
          target: matched[kept[card]],
          rows: <StatementRow>[
            for (final (int row, ParsedEntry e) in c.entries.indexed)
              StatementRow(
                entry: e,
                categoryId: suggestCategoryId(e.description, categories),
                pair: partner[(card: card, row: row)],
              ),
          ],
        ),
    ];
    return (bank: statement.bank, groups: await refresh(groups));
  }

  /// Дубли по счетам карт и галочки — после разбора или смены счёта карты
  /// ([before] — как было до смены: ручные галочки остальных строк
  /// сохраняются).
  Future<List<StatementGroup>> refresh(
    List<StatementGroup> groups, {
    List<StatementGroup>? before,
  }) async {
    final List<StatementRow> rows = <StatementRow>[
      for (final StatementGroup g in groups) ...g.rows,
    ];
    final Set<int> duplicates = await _duplicates(
      rows.map((StatementRow r) => r.entry).toList(),
      accounts: <int?>[
        for (final StatementGroup g in groups)
          for (final StatementRow _ in g.rows)
            switch (g.target) {
              ExistingCardAccount(:final int accountId) => accountId,
              _ => null,
            },
      ],
    );
    int index = 0;
    final List<StatementGroup> marked = <StatementGroup>[
      for (final StatementGroup g in groups)
        g.copyWith(
          rows: <StatementRow>[
            for (final StatementRow r in g.rows)
              r.copyWith(isDuplicate: duplicates.contains(index++)),
          ],
        ),
    ];
    return settleIncludes(marked, before: before);
  }
}
