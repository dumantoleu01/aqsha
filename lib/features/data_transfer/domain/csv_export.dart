import '../../../core/xlsx/xlsx_book.dart';
import '../../transactions/domain/transaction_list_item.dart';
import 'csv_codec.dart';
import 'table_export_labels.dart';
import 'transaction_export_row.dart';

/// CSV операций [items] для Excel: колонки [AqshaColumn] по порядку,
/// старые сверху, дата `дд.мм.гггг`, время `чч:мм`, сумма с запятой и
/// двумя знаками (расход — с минусом), валюта кодом (₸ → `KZT`),
/// разделитель `;`, строки CRLF. BOM добавляет `csvBytesWithBom`.
/// Ячейки — те же, что в книге Excel ([transactionExportCells]).
String buildTransactionsCsv(
  List<TransactionListItem> items,
  TableExportLabels labels,
) {
  return encodeCsv(<List<String>>[
    labels.headerRow,
    for (final TransactionListItem t in exportOrder(items))
      <String>[
        for (final XlsxCell? c in transactionExportCells(t, labels)) _text(c),
      ],
  ]);
}

/// Ячейка → текст CSV.
String _text(XlsxCell? cell) => switch (cell) {
  null => '',
  XlsxText(:final String value) => csvSafeText(value),
  XlsxDate(:final DateTime value) =>
    '${_two(value.day)}.${_two(value.month)}.${value.year}',
  XlsxTime(:final int hour, :final int minute) =>
    '${_two(hour)}:${_two(minute)}',
  XlsxNumber(:final num value) => csvAmount((value * 100).round()),
  XlsxBool(:final bool value) => value ? '1' : '0',
};

/// Текст, который Excel принял бы за формулу (`=`, `+`, `-`, `@` в
/// начале), — с апострофом: так его покажут как текст, а не выполнят.
/// Импорт апостроф снимает (`unguardCsvText`).
String csvSafeText(String value) =>
    _formulaStart.hasMatch(value) ? "'$value" : value;

/// Обратно к [csvSafeText]: `'=1+1` → `=1+1`.
String unguardCsvText(String value) =>
    value.startsWith("'") && _formulaStart.hasMatch(value.substring(1))
    ? value.substring(1)
    : value;

final RegExp _formulaStart = RegExp(r'^[=+\-@]');

/// Тиыны → «-2500,50»: без разделителей тысяч (Excel узнаёт число),
/// запятая и два знака.
String csvAmount(int minor) {
  final String sign = minor < 0 ? '-' : '';
  final int abs = minor.abs();
  return '$sign${abs ~/ 100},${_two(abs % 100)}';
}

String _two(int n) => n.toString().padLeft(2, '0');
