import 'dart:typed_data';

import 'package:injectable/injectable.dart';

import '../../transactions/domain/transaction_list_item.dart';
import '../../transactions/domain/transactions_repository.dart';
import 'csv_export.dart';
import 'csv_export_period.dart';
import 'csv_text_decoder.dart';

/// Готовый файл выгрузки: имя, байты и сколько в нём операций.
class CsvExportFile {
  const CsvExportFile({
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

  Future<CsvExportFile> call(
    CsvExportRange range,
    CsvExportLabels labels,
  ) async {
    final List<TransactionListItem> items = await _transactions
        .watchTransactionsBetween(range.start, range.end)
        .first;
    return CsvExportFile(
      fileName: range.fileName,
      bytes: Uint8List.fromList(
        csvBytesWithBom(buildTransactionsCsv(items, labels)),
      ),
      count: items.length,
    );
  }
}
