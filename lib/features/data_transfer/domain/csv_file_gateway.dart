import 'dart:typed_data';

/// Выбранный файл: имя и байты.
class PickedCsvFile {
  const PickedCsvFile({required this.name, required this.bytes});

  final String name;
  final Uint8List bytes;
}

/// Выбор и сохранение файлов CSV (в приложении — системные окна
/// `file_picker`, в тестах — фейк).
abstract interface class CsvFileGateway {
  /// Выбрать файл; отменили — `null`.
  Future<PickedCsvFile?> pick();

  /// Сохранить [bytes] под именем [fileName]; `false` — отменили. Не
  /// получилось — [CsvFileException].
  Future<bool> save({required String fileName, required Uint8List bytes});
}

/// Системное окно файлов не сработало.
class CsvFileException implements Exception {
  const CsvFileException(this.message);

  final String message;

  @override
  String toString() => 'CsvFileException: $message';
}
