import 'package:injectable/injectable.dart';

import '../../accounts/domain/account.dart';
import '../../categories/domain/category.dart';
import '../../categories/domain/category_matcher.dart';
import '../../merchant_rules/domain/merchant_rule.dart';
import '../../merchant_rules/domain/merchant_rules_repository.dart';
import 'card_target.dart';
import 'find_import_duplicates.dart';
import 'find_opening_fix.dart';
import 'find_transfer_counterparts.dart';
import 'match_statement_cards.dart';
import 'opening_fix.dart';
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
/// категория по «Моим местам» и словам из описания, переводы между своими
/// картами и с
/// другими своими счетами, дубли того, что уже в базе, поправка начального
/// остатка своего счёта. Дубли и свои переводы без пары — без галочки.
@lazySingleton
class PreviewStatementImport {
  PreviewStatementImport(
    this._parser,
    this._duplicates,
    this._counterparts,
    this._openings,
    this._places,
  );

  final StatementParser _parser;
  final FindImportDuplicates _duplicates;
  final FindTransferCounterparts _counterparts;
  final FindOpeningFix _openings;
  final MerchantRulesRepository _places;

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
    final Map<String, int> places = <String, int>{
      for (final MerchantRule r in await _places.watchRules().first)
        r.key: r.categoryId,
    };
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
                categoryId: suggestCategoryId(
                  e.description,
                  e.type,
                  categories,
                  places: places,
                ),
                pair: partner[(card: card, row: row)],
              ),
          ],
        ),
    ];
    return (bank: statement.bank, groups: await refresh(groups));
  }

  /// Дубли по счетам карт, галочки и поправки начального остатка — после
  /// разбора или смены счёта карты ([before] — как было до смены: ручные
  /// галочки остальных строк и снятая галочка поправки того же счёта
  /// сохраняются).
  Future<List<StatementGroup>> refresh(
    List<StatementGroup> groups, {
    List<StatementGroup>? before,
  }) async {
    final List<StatementRow> rows = <StatementRow>[
      for (final StatementGroup g in groups) ...g.rows,
    ];
    final ImportDuplicates duplicates = await _duplicates(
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
              _marked(r, duplicates, index++),
          ],
        ),
    ];
    final Map<StatementRowRef, StatementCounterpart> found =
        await _counterparts(marked);
    final List<StatementGroup> linked = <StatementGroup>[
      for (final (int card, StatementGroup g) in marked.indexed)
        g.copyWith(
          rows: <StatementRow>[
            for (final (int row, StatementRow r) in g.rows.indexed)
              _link(r, found[(card: card, row: row)], groups[card].rows[row]),
          ],
        ),
    ];
    final List<StatementGroup> settled = settleIncludes(linked, before: before);
    return <StatementGroup>[
      for (final (int card, StatementGroup g) in settled.indexed)
        g.copyWith(
          openingFix: _keepChoice(
            await _openings(g.card, g.target),
            groups[card].openingFix,
          ),
        ),
    ];
  }

  /// Строка [i] — дубль ли, какой черновик закрыла; связь — заново.
  static StatementRow _marked(StatementRow r, ImportDuplicates d, int i) =>
      r.copyWith(
        isDuplicate: d.rows.contains(i),
        draftId: d.drafts[i],
        counterpart: null,
      );

  /// Снятая раньше галочка поправки того же счёта остаётся снятой.
  static OpeningFix? _keepChoice(OpeningFix? found, OpeningFix? was) {
    if (found == null || was == null) return found;
    return was.accountId == found.accountId && !was.apply
        ? found.copyWith(apply: false)
        : found;
  }

  /// Запись на другом счёте; снятая раньше связь с той же записью остаётся
  /// снятой.
  static StatementRow _link(
    StatementRow r,
    StatementCounterpart? found,
    StatementRow was,
  ) {
    if (found == null) return r.copyWith(linked: true);
    final bool keep = was.counterpart == found && !was.linked;
    return r.copyWith(counterpart: found, linked: !keep);
  }
}
