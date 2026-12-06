import 'dart:typed_data';

import 'package:injectable/injectable.dart';

import '../../transactions/domain/transaction_list_item.dart';
import '../../transactions/domain/transactions_repository.dart';
import 'csv_export.dart';
import 'table_export_period.dart';
import 'csv_text_decoder.dart';

/// Готовый файл выгрузки: имя, байты и сколько в нём операций.
class TableExportFile {
  const TableExportFile({
    required this.fileName,
    required this.bytes,
    required this.count,
  });

  final String fileName;
  final Uint8List bytes;
  final int count;
}

/// Подтверждённые операции периода → CSV для Excel (UTF-8 с BOM, `;`).
@lazySingleton
class ExportTransactionsCsv {
  ExportTransactionsCsv(this._transactions);

  final TransactionsRepository _transactions;

  Future<TableExportFile> call(
    TableExportRange range,
    TableExportLabels labels,
  ) async {
    final List<TransactionListItem> items = await _transactions
        .watchTransactionsBetween(range.start, range.end)
        .first;
    return TableExportFile(
      fileName: range.fileName,
      bytes: Uint8List.fromList(
        csvBytesWithBom(buildTransactionsCsv(items, labels)),
      ),
      count: items.length,
    );
  }
}
