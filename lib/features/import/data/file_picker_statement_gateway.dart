import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

import '../domain/statement_file_gateway.dart';

/// Выбор PDF-выписки системным окном `file_picker`.
@LazySingleton(as: StatementFileGateway)
class FilePickerStatementGateway implements StatementFileGateway {
  @override
  Future<Uint8List?> pick() async {
    // На Android фильтр по расширению прячет часть файлов (из Telegram,
    // «Загрузок») — берём любой, PDF узнаётся по первым байтам.
    final bool android = defaultTargetPlatform == TargetPlatform.android;
    try {
      final FilePickerResult? picked = await FilePicker.pickFiles(
        type: android ? FileType.any : FileType.custom,
        allowedExtensions: android ? null : const <String>['pdf'],
        withData: true,
      );
      if (picked == null || picked.files.isEmpty) return null;
      final PlatformFile file = picked.files.single;
      return file.bytes ?? await _read(file.path);
    } on PlatformException catch (e) {
      throw StatementFileException(e.message ?? e.code);
    }
  }

  /// На части платформ байтов в ответе нет — читаем по пути.
  static Future<Uint8List?> _read(String? path) async {
    if (path == null) return null;
    try {
      return await File(path).readAsBytes();
    } on FileSystemException catch (e) {
      throw StatementFileException(e.message);
    }
  }
}
