import 'package:injectable/injectable.dart';

import '../../categories/domain/category.dart';
import 'category_matcher.dart';
import 'find_import_duplicates.dart';
import 'own_transfer_hint.dart';
import 'parsed_entry.dart';
import 'statement_parser.dart';
import 'statement_row.dart';

/// Текст выписки → строки предпросмотра: категория по словам из описания,
/// дубли того, что уже в базе. Дубли и переводы между своими счетами — без
/// галочки.
@lazySingleton
class PreviewStatementImport {
  PreviewStatementImport(this._parser, this._duplicates);

  final StatementParser _parser;
  final FindImportDuplicates _duplicates;

  Future<List<StatementRow>> call(
    String text,
    List<Category> categories,
  ) async {
    final List<ParsedEntry> entries = _parser.parse(text);
    final Set<int> duplicates = await _duplicates(entries);
    return <StatementRow>[
      for (final (int i, ParsedEntry e) in entries.indexed)
        StatementRow(
          entry: e,
          categoryId: suggestCategoryId(e.description, categories),
          isDuplicate: duplicates.contains(i),
          include: !duplicates.contains(i) && !isOwnTransfer(e),
        ),
    ];
  }
}
