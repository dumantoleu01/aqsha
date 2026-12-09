import 'package:injectable/injectable.dart';

import '../../accounts/domain/account.dart';
import '../../categories/domain/category.dart';
import 'category_matcher.dart';
import 'find_import_duplicates.dart';
import 'card_target.dart';
import 'match_statement_cards.dart';
import 'own_transfer_hint.dart';
import 'parsed_entry.dart';
import 'parsed_statement.dart';
import 'statement_group.dart';
import 'statement_parser.dart';
import 'statement_row.dart';

/// Предпросмотр выписки: банк и карты со счётом и строками.
typedef StatementPreviewData = ({
  StatementBank bank,
  List<StatementGroup> groups,
});

/// Текст выписки → карты со строками: счёт карты по последним цифрам,
/// категория по словам из описания, дубли того, что уже в базе. Дубли и
/// переводы между своими счетами — без галочки.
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
    final ParsedStatement statement = _parser.parse(text);
    final Set<int> duplicates = await _duplicates(statement.entries);
    final List<CardTarget> targets = matchStatementCards(
      statement,
      accounts,
      accounts.first.id,
    );
    int index = 0;
    StatementRow row(ParsedEntry e) {
      final bool duplicate = duplicates.contains(index++);
      return StatementRow(
        entry: e,
        categoryId: suggestCategoryId(e.description, categories),
        isDuplicate: duplicate,
        include: !duplicate && !isOwnTransfer(e),
      );
    }

    return (
      bank: statement.bank,
      groups: <StatementGroup>[
        for (final (int i, StatementCard card) in statement.cards.indexed)
          if (card.entries.isNotEmpty)
            StatementGroup(
              card: card,
              target: targets[i],
              rows: card.entries.map(row).toList(),
            ),
      ],
    );
  }
}
