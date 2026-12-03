import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;

import '../domain/captured_payment.dart';
import 'capture_directory.dart';

/// «Входящие» iOS: `<applicationSupport>/capture_inbox/*.json`.
///
/// Swift пишет по файлу на оплату (атомарно), Flutter читает по порядку
/// имён (`<epochMillis>-<id>.json`) и удаляет обработанные.
@lazySingleton
class CaptureInboxSource {
  CaptureInboxSource(this._dir);

  final CaptureDirectory _dir;

  static const String folderName = 'capture_inbox';

  /// Передаёт каждую оплату в [handle] и удаляет файл после успеха.
  /// Битый файл пропускается и удаляется. Если [handle] бросил исключение —
  /// файл остаётся (повтор при следующем запуске), исключение пробрасывается.
  /// Возвращает число обработанных оплат.
  Future<int> drain(Future<void> Function(CapturedPayment) handle) async {
    final Directory inbox = Directory(
      p.join((await _dir.root()).path, folderName),
    );
    if (!await inbox.exists()) return 0;

    final List<File> files = await inbox
        .list()
        .where(
          (FileSystemEntity e) => e is File && p.extension(e.path) == '.json',
        )
        .cast<File>()
        .toList();
    files.sort(
      (File a, File b) => p.basename(a.path).compareTo(p.basename(b.path)),
    );

    int processed = 0;
    for (final File file in files) {
      final CapturedPayment? payment = await _read(file);
      if (payment != null) {
        await handle(payment);
        processed++;
      }
      await _deleteQuietly(file);
    }
    return processed;
  }

  Future<CapturedPayment?> _read(File file) async {
    try {
      final Object? json = jsonDecode(await file.readAsString());
      return CapturedPayment.fromJson(json! as Map<String, dynamic>);
    } on FormatException catch (e) {
      _log(file, e);
    } on TypeError catch (e) {
      _log(file, e);
    } on ArgumentError catch (e) {
      _log(file, e); // неизвестное значение enum (kind)
    } on FileSystemException catch (e) {
      _log(file, e);
    }
    return null;
  }

  Future<void> _deleteQuietly(File file) async {
    try {
      await file.delete();
    } on FileSystemException catch (e) {
      _log(file, e); // уже удалён — не страшно
    }
  }

  void _log(File file, Object error) =>
      debugPrint('CaptureInbox: skip ${p.basename(file.path)}: $error');
}
