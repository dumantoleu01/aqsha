import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../domain/table_file_gateway.dart';

/// Системные окна файлов через `file_picker` — так же, как резервная копия.
/// Сохранение — с расширением из имени файла (`.xlsx` или `.csv`).
/// «Поделиться» — `share_plus`: файл кладётся во временную папку под своим
/// именем, чтобы в мессенджере он пришёл как `aqsha_2026.xlsx`.
@LazySingleton(as: TableFileGateway)
class FilePickerTableGateway implements TableFileGateway {
  @override
  Future<PickedTableFile?> pick() async {
    // На Android у CSV разные MIME-типы (text/csv, text/comma-separated-
    // values…) и фильтр по расширению прячет часть файлов — берём любой;
    // формат узнаётся по первым байтам (`readTableFile`). PDF — выписка
    // банка, её передаём в импорт выписки.
    final bool android = defaultTargetPlatform == TargetPlatform.android;
    try {
      final FilePickerResult? picked = await FilePicker.pickFiles(
        type: android ? FileType.any : FileType.custom,
        allowedExtensions: android
            ? null
            : const <String>['xlsx', 'csv', 'txt', 'pdf'],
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

  @override
  Future<bool> share({
    required String fileName,
    required Uint8List bytes,
    ShareAnchor? anchor,
  }) async {
    try {
      final Directory dir = Directory(
        p.join((await getTemporaryDirectory()).path, 'export'),
      );
      await dir.create(recursive: true);
      final File file = File(p.join(dir.path, fileName));
      await file.writeAsBytes(bytes, flush: true);
      final ShareResult result = await SharePlus.instance.share(
        ShareParams(
          files: <XFile>[XFile(file.path, mimeType: _mime(fileName))],
          sharePositionOrigin: anchor == null
              ? null
              : Rect.fromLTWH(
                  anchor.left,
                  anchor.top,
                  anchor.width,
                  anchor.height,
                ),
        ),
      );
      return result.status != ShareResultStatus.dismissed;
    } on PlatformException catch (e) {
      throw TableFileException(e.message ?? e.code);
    } on FileSystemException catch (e) {
      throw TableFileException(e.message);
    }
  }

  static String _mime(String fileName) => _extension(fileName) == 'xlsx'
      ? 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
      : 'text/csv';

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
