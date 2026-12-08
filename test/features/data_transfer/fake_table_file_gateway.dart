import 'dart:typed_data';

import 'package:aqsha/features/data_transfer/domain/table_file_gateway.dart';

/// Файлы без системных окон: что «выберут» — задаёт тест, сохранённое
/// запоминается.
class FakeTableFileGateway implements TableFileGateway {
  FakeTableFileGateway({
    this.picked,
    this.saveResult = true,
    this.shareResult = true,
  });

  PickedTableFile? picked;
  bool saveResult;
  bool shareResult;
  final Map<String, Uint8List> saved = <String, Uint8List>{};
  final Map<String, Uint8List> shared = <String, Uint8List>{};

  @override
  Future<PickedTableFile?> pick() async => picked;

  @override
  Future<bool> save({
    required String fileName,
    required Uint8List bytes,
  }) async {
    if (saveResult) saved[fileName] = bytes;
    return saveResult;
  }

  @override
  Future<bool> share({
    required String fileName,
    required Uint8List bytes,
    ShareAnchor? anchor,
  }) async {
    if (shareResult) shared[fileName] = bytes;
    return shareResult;
  }
}
