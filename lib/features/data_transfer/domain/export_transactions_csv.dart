import 'dart:typed_data';

import 'package:injectable/injectable.dart';

import '../../transactions/domain/transaction_list_item.dart';
import '../../transactions/domain/transactions_repository.dart';
import 'csv_export.dart';
import 'csv_text_decoder.dart';
import 'table_export_file.dart';
import 'table_export_labels.dart';
import 'table_export_period.dart';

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
      fileName: '${range.baseName}.csv',
      bytes: Uint8List.fromList(
        csvBytesWithBom(buildTransactionsCsv(items, labels)),
      ),
      count: items.length,
    );
  }
}
