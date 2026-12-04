import '../../../core/enums.dart';
import 'csv_cell_parsers.dart';
import 'csv_columns.dart';
import 'csv_entry_draft.dart';

/// Почему строку не импортируем.
enum CsvSkipReason { noDate, noAmount, noTransferAccount, duplicate }

/// Разобранные строки и сколько пропущено по каждой причине.
class CsvRowsReading {
  const CsvRowsReading(this.drafts, this.skipped);

  final List<CsvEntryDraft> drafts;
  final Map<CsvSkipReason, int> skipped;
}

/// Строки [rows] (без заголовка) по сопоставлению [fields] → черновики.
/// Порядок день/месяц в датах через «/» — по всей колонке дат. Тип — из
/// колонки «Тип», если она есть и слово понятно, иначе по знаку суммы
/// (минус — расход). Нет даты или суммы (или сумма ноль) — пропуск.
CsvRowsReading readCsvRows(List<List<String>> rows, List<CsvField> fields) {
  String? cell(List<String> row, CsvField field) {
    final int i = fields.indexOf(field);
    if (i < 0 || i >= row.length) return null;
    final String value = row[i].trim();
    return value.isEmpty ? null : value;
  }

  final CsvDateReader dates = CsvDateReader.forSamples(<String>[
    for (final List<String> row in rows) ?cell(row, CsvField.date),
  ]);
  final List<CsvEntryDraft> drafts = <CsvEntryDraft>[];
  final Map<CsvSkipReason, int> skipped = <CsvSkipReason, int>{};
  void skip(CsvSkipReason reason) =>
      skipped[reason] = (skipped[reason] ?? 0) + 1;

  for (final List<String> row in rows) {
    final DateTime? date = dates.read(
      cell(row, CsvField.date) ?? '',
      time: cell(row, CsvField.time),
    );
    if (date == null) {
      skip(CsvSkipReason.noDate);
      continue;
    }
    final int amount =
        parseCsvAmountMinor(cell(row, CsvField.amount) ?? '') ?? 0;
    if (amount == 0) {
      skip(CsvSkipReason.noAmount);
      continue;
    }
    final EntryType type =
        parseCsvEntryType(cell(row, CsvField.type) ?? '') ??
        (amount < 0 ? EntryType.expense : EntryType.income);
    drafts.add(
      CsvEntryDraft(
        date: date,
        amountMinor: amount.abs(),
        type: type,
        category: cell(row, CsvField.category),
        account: cell(row, CsvField.account),
        transferAccount: cell(row, CsvField.transferAccount),
        note: cell(row, CsvField.note),
        merchant: cell(row, CsvField.merchant),
      ),
    );
  }
  return CsvRowsReading(drafts, skipped);
}
