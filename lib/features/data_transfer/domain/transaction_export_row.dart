import '../../../core/enums.dart';
import '../../../core/xlsx/xlsx_book.dart';
import '../../transactions/domain/transaction_list_item.dart';
import 'table_columns.dart';
import 'table_export_labels.dart';

/// Операции в порядке выгрузки: старые сверху, в одну минуту — по номеру.
List<TransactionListItem> exportOrder(List<TransactionListItem> items) =>
    <TransactionListItem>[...items]
      ..sort((TransactionListItem a, TransactionListItem b) {
        final int byDate = a.date.compareTo(b.date);
        return byDate != 0 ? byDate : a.id.compareTo(b.id);
      });

/// Ячейки строки операции [t] в порядке [AqshaColumn] — одни и те же для
/// Excel и CSV: дата и время отдельно, сумма в тенге (расход — с минусом;
/// [signed] `false` — без знака: на листе «Расходы» минус лишний), у
/// перевода — счёт получателя без категории.
List<XlsxCell?> transactionExportCells(
  TransactionListItem t,
  TableExportLabels labels, {
  bool signed = true,
}) {
  final Map<AqshaColumn, XlsxCell?> cells = <AqshaColumn, XlsxCell?>{
    AqshaColumn.date: XlsxDate(DateTime(t.date.year, t.date.month, t.date.day)),
    AqshaColumn.time: XlsxTime(t.date.hour, t.date.minute),
    AqshaColumn.type: XlsxText(labels.types[t.type] ?? t.type.name),
    AqshaColumn.amount: XlsxNumber(
      (signed && t.type == EntryType.expense ? -t.amountMinor : t.amountMinor) /
          100,
      money: true,
    ),
    AqshaColumn.currency: XlsxText(t.currency),
    AqshaColumn.account: XlsxText(t.accountName),
    AqshaColumn.transferAccount: t.isTransfer
        ? _text(t.transferAccountName)
        : null,
    AqshaColumn.category: t.isTransfer
        ? null
        : _text(t.categoryName(labels.languageCode)),
    AqshaColumn.note: _text(t.note),
    AqshaColumn.merchant: _text(t.merchant),
    AqshaColumn.source: XlsxText(labels.sources[t.source] ?? t.source.name),
  };
  return <XlsxCell?>[for (final AqshaColumn c in AqshaColumn.values) cells[c]];
}

XlsxText? _text(String? value) =>
    value == null || value.isEmpty ? null : XlsxText(value);
