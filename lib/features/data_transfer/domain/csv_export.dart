import '../../../core/enums.dart';
import '../../transactions/domain/transaction_list_item.dart';
import 'csv_codec.dart';
import 'table_columns.dart';

/// Подписи экспорта на языке интерфейса: заголовки колонок, типы
/// операций, источники; [languageCode] — язык имён категорий.
class TableExportLabels {
  const TableExportLabels({
    required this.languageCode,
    required this.headers,
    required this.types,
    required this.sources,
  });

  final String languageCode;
  final Map<AqshaColumn, String> headers;
  final Map<EntryType, String> types;
  final Map<TransactionSource, String> sources;

  List<String> get headerRow => <String>[
    for (final AqshaColumn c in AqshaColumn.values) headers[c] ?? c.name,
  ];
}

/// CSV операций [items] для Excel: колонки [AqshaColumn] по порядку,
/// старые сверху, дата `дд.мм.гггг`, время `чч:мм`, сумма с запятой и
/// двумя знаками (расход — с минусом), валюта кодом (₸ → `KZT`),
/// разделитель `;`, строки CRLF. BOM добавляет `csvBytesWithBom`.
String buildTransactionsCsv(
  List<TransactionListItem> items,
  TableExportLabels labels,
) {
  final List<TransactionListItem> sorted = <TransactionListItem>[...items]
    ..sort((TransactionListItem a, TransactionListItem b) {
      final int byDate = a.date.compareTo(b.date);
      return byDate != 0 ? byDate : a.id.compareTo(b.id);
    });
  return encodeCsv(<List<String>>[
    labels.headerRow,
    for (final TransactionListItem t in sorted) _row(t, labels),
  ]);
}

List<String> _row(TransactionListItem t, TableExportLabels labels) {
  final Map<AqshaColumn, String> cells = <AqshaColumn, String>{
    AqshaColumn.date:
        '${_two(t.date.day)}.${_two(t.date.month)}.${t.date.year}',
    AqshaColumn.time: '${_two(t.date.hour)}:${_two(t.date.minute)}',
    AqshaColumn.type: labels.types[t.type] ?? t.type.name,
    AqshaColumn.amount: csvAmount(
      t.type == EntryType.expense ? -t.amountMinor : t.amountMinor,
    ),
    AqshaColumn.currency: t.currency,
    AqshaColumn.account: t.accountName,
    AqshaColumn.transferAccount: t.isTransfer
        ? t.transferAccountName ?? ''
        : '',
    AqshaColumn.category: t.isTransfer
        ? ''
        : t.categoryName(labels.languageCode) ?? '',
    AqshaColumn.note: t.note ?? '',
    AqshaColumn.merchant: t.merchant ?? '',
    AqshaColumn.source: labels.sources[t.source] ?? t.source.name,
  };
  return <String>[for (final AqshaColumn c in AqshaColumn.values) cells[c]!];
}

/// Тиыны → «-2500,50»: без разделителей тысяч (Excel узнаёт число),
/// запятая и два знака.
String csvAmount(int minor) {
  final String sign = minor < 0 ? '-' : '';
  final int abs = minor.abs();
  return '$sign${abs ~/ 100},${_two(abs % 100)}';
}

String _two(int n) => n.toString().padLeft(2, '0');
