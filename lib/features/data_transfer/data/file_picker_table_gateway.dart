import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;

import '../domain/table_file_gateway.dart';

/// Системные окна файлов через `file_picker` — так же, как резервная копия.
/// Сохранение — с расширением из имени файла (`.xlsx` или `.csv`).
@LazySingleton(as: TableFileGateway)
class FilePickerTableGateway implements TableFileGateway {
  @override
  Future<PickedTableFile?> pick() async {
    // На Android у CSV разные MIME-типы (text/csv, text/comma-separated-
    // values…) и фильтр по расширению прячет часть файлов — берём любой;
    // формат узнаётся по первым байтам (`readTableFile`).
    final bool android = defaultTargetPlatform == TargetPlatform.android;
    try {
      final FilePickerResult? picked = await FilePicker.pickFiles(
        type: android ? FileType.any : FileType.custom,
        allowedExtensions: android
            ? null
            : const <String>['xlsx', 'csv', 'txt'],
        withData: true,
      );
      if (picked == null || picked.files.isEmpty) return null;
      final PlatformFile file = picked.files.single;
      final Uint8List? bytes = file.bytes ?? await _read(file.path);
      if (bytes == null) return null;
      return PickedTableFile(name: file.name, bytes: bytes);
    } on PlatformException catch (e) {
      throw TableFileException(e.message ?? e.code);
    }
  }

  @override
  Future<bool> save({
    required String fileName,
    required Uint8List bytes,
  }) async {
    try {
      final String? path = await FilePicker.saveFile(
        fileName: fileName,
        bytes: bytes,
        type: FileType.custom,
        allowedExtensions: <String>[_extension(fileName)],
      );
      return path != null;
    } on PlatformException catch (e) {
      throw TableFileException(e.message ?? e.code);
    }
  }

  /// `aqsha_2026.xlsx` → `xlsx`.
  static String _extension(String fileName) {
    final String ext = p.extension(fileName);
    return ext.isEmpty ? 'csv' : ext.substring(1);
  }

  /// На части платформ байтов в ответе нет — читаем по пути.
  static Future<Uint8List?> _read(String? path) async {
    if (path == null) return null;
    try {
      return await File(path).readAsBytes();
    } on FileSystemException {
      return null;
    }
  }
}
