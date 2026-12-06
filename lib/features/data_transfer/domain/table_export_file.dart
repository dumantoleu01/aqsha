import 'dart:typed_data';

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
