import 'dart:convert';
import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;

import '../domain/capture_snapshot.dart';
import 'capture_directory.dart';

/// Пишет `capture_snapshot.json` атомарно: во временный файл, затем rename —
/// Swift никогда не увидит недописанный JSON.
@lazySingleton
class CaptureSnapshotWriter {
  CaptureSnapshotWriter(this._dir);

  final CaptureDirectory _dir;

  static const String fileName = 'capture_snapshot.json';

  Future<void> write(CaptureSnapshot snapshot) async {
    final Directory root = await _dir.root();
    await root.create(recursive: true);
    final File temp = File(p.join(root.path, '$fileName.tmp'));
    await temp.writeAsString(jsonEncode(snapshot.toJson()), flush: true);
    await temp.rename(p.join(root.path, fileName));
  }
}
