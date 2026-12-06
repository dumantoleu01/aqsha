import 'dart:typed_data';

/// Выбранный файл: имя и байты.
class PickedTableFile {
  const PickedTableFile({required this.name, required this.bytes});

  final String name;
  final Uint8List bytes;
}

/// Выбор и сохранение файлов CSV (в приложении — системные окна
/// `file_picker`, в тестах — фейк).
abstract interface class TableFileGateway {
  /// Выбрать файл; отменили — `null`.
  Future<PickedTableFile?> pick();

  /// Сохранить [bytes] под именем [fileName]; `false` — отменили. Не
  /// получилось — [TableFileException].
  Future<bool> save({required String fileName, required Uint8List bytes});
}

/// Системное окно файлов не сработало.
class TableFileException implements Exception {
  const TableFileException(this.message);

  final String message;

  @override
  String toString() => 'TableFileException: $message';
}
