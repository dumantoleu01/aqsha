import 'dart:isolate';

import '../../../core/xlsx/xlsx_book.dart';
import '../../../core/xlsx/xlsx_reader.dart';
import 'csv_table.dart';
import 'import_table.dart';
import 'xlsx_import_table.dart';

/// Читает книгу; в приложении — в изоляте, в тестах можно сразу.
typedef XlsxDecode = Future<XlsxBook> Function(List<int> bytes);

Future<XlsxBook> decodeXlsxInIsolate(List<int> bytes) =>
    Isolate.run(() => decodeXlsx(bytes));

/// Прочитанный файл: таблица операций и, если это Excel, вся книга.
class TableFileContent {
  const TableFileContent(this.table, {this.book});

  final ImportTable table;
  final XlsxBook? book;
}

/// Байты файла → таблица. Формат — по первым байтам, а не по расширению:
/// zip (`PK`) и OLE (старый `.xls`, файл с паролем) — Excel, остальное —
/// CSV. Не таблица — `null`; Excel, который не прочитать, —
/// `XlsxException`.
Future<TableFileContent?> readTableFile(
  List<int> bytes, {
  List<OperationSheet> operationSheets = const <OperationSheet>[],
  XlsxDecode decode = decodeXlsxInIsolate,
}) async {
  if (!looksLikeExcel(bytes)) {
    final ImportTable? csv = readCsvTable(bytes);
    return csv == null ? null : TableFileContent(csv);
  }
  final XlsxBook book = await decode(bytes);
  final ImportTable? table = importTableFromXlsx(
    book,
    operationSheets: operationSheets,
  );
  return table == null ? null : TableFileContent(table, book: book);
}

/// Начало файла — zip или контейнер OLE.
bool looksLikeExcel(List<int> bytes) =>
    bytes.length >= 4 &&
    ((bytes[0] == 0x50 && bytes[1] == 0x4B) ||
        (bytes[0] == 0xD0 &&
            bytes[1] == 0xCF &&
            bytes[2] == 0x11 &&
            bytes[3] == 0xE0));
