import '../../../core/enums.dart';
import 'cell_parsers.dart';
import 'csv_export.dart';
import 'table_columns.dart';
import 'table_entry_draft.dart';

/// Почему строку не импортируем.
enum TableSkipReason { noDate, noAmount, noTransferAccount, duplicate }

/// Разобранные строки и сколько пропущено по каждой причине.
class TableRowsReading {
  const TableRowsReading(this.drafts, this.skipped);

  final List<TableEntryDraft> drafts;
  final Map<TableSkipReason, int> skipped;
}

/// Строки [rows] (без заголовка) по сопоставлению [fields] → черновики.
/// Порядок день/месяц в датах через «/» — по всей колонке дат. Тип — из
/// колонки «Тип», если она есть и слово понятно, иначе по знаку суммы
/// (минус — расход). Нет даты или суммы (или сумма ноль) — пропуск.
TableRowsReading readTableRows(
  List<List<String>> rows,
  List<TableField> fields,
) {
  String? cell(List<String> row, TableField field) {
    final int i = fields.indexOf(field);
    if (i < 0 || i >= row.length) return null;
    final String value = unguardCsvText(row[i].trim());
    return value.isEmpty ? null : value;
  }

  final CellDateReader dates = CellDateReader.forSamples(<String>[
    for (final List<String> row in rows) ?cell(row, TableField.date),
  ]);
  final List<TableEntryDraft> drafts = <TableEntryDraft>[];
  final Map<TableSkipReason, int> skipped = <TableSkipReason, int>{};
  void skip(TableSkipReason reason) =>
      skipped[reason] = (skipped[reason] ?? 0) + 1;

  for (final List<String> row in rows) {
    final DateTime? date = dates.read(
      cell(row, TableField.date) ?? '',
      time: cell(row, TableField.time),
    );
    if (date == null) {
      skip(TableSkipReason.noDate);
      continue;
    }
    final int amount =
        parseCellAmountMinor(cell(row, TableField.amount) ?? '') ?? 0;
    if (amount == 0) {
      skip(TableSkipReason.noAmount);
      continue;
    }
    final EntryType type =
        parseCellEntryType(cell(row, TableField.type) ?? '') ??
        (amount < 0 ? EntryType.expense : EntryType.income);
    drafts.add(
      TableEntryDraft(
        date: date,
        amountMinor: amount.abs(),
        type: type,
        category: cell(row, TableField.category),
        account: cell(row, TableField.account),
        transferAccount: cell(row, TableField.transferAccount),
        note: cell(row, TableField.note),
        merchant: cell(row, TableField.merchant),
      ),
    );
  }
  return TableRowsReading(drafts, skipped);
}
