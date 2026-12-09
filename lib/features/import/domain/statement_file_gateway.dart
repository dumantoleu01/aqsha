import 'dart:typed_data';

/// Выбор файла выписки (в приложении — системное окно `file_picker`, в
/// тестах — фейк).
abstract interface class StatementFileGateway {
  /// Байты выбранного файла; отменили — `null`. Окно не сработало —
  /// [StatementFileException].
  Future<Uint8List?> pick();
}

/// Системное окно файлов не сработало.
class StatementFileException implements Exception {
  const StatementFileException(this.message);

  final String message;

  @override
  String toString() => 'StatementFileException: $message';
}
