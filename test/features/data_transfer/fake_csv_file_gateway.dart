import 'dart:typed_data';

import 'package:aqsha/features/data_transfer/domain/csv_file_gateway.dart';

/// Файлы без системных окон: что «выберут» — задаёт тест, сохранённое
/// запоминается.
class FakeCsvFileGateway implements CsvFileGateway {
  FakeCsvFileGateway({this.picked, this.saveResult = true});

  PickedCsvFile? picked;
  bool saveResult;
  final Map<String, Uint8List> saved = <String, Uint8List>{};

  @override
  Future<PickedCsvFile?> pick() async => picked;

  @override
  Future<bool> save({
    required String fileName,
    required Uint8List bytes,
  }) async {
    if (saveResult) saved[fileName] = bytes;
    return saveResult;
  }
}
