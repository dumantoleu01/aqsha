import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';

/// Корень обмена файлами со Swift: `Library/Application Support` приложения
/// (`getApplicationSupportDirectory()` = `FileManager.applicationSupportDirectory`).
@lazySingleton
class CaptureDirectory {
  CaptureDirectory() : _fixed = null;

  /// Фиксированная папка (тесты на временной директории).
  @visibleForTesting
  CaptureDirectory.fixed(Directory dir) : _fixed = dir;

  final Directory? _fixed;

  Future<Directory> root() async =>
      _fixed ?? await getApplicationSupportDirectory();
}
