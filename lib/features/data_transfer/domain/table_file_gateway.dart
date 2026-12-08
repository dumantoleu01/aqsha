import 'dart:typed_data';

/// Выбранный файл: имя и байты.
class PickedTableFile {
  const PickedTableFile({required this.name, required this.bytes});

  final String name;
  final Uint8List bytes;
}

/// Где на экране кнопка «Поделиться» — на iPad окно «Поделиться» всплывает
/// от неё (логические пиксели).
typedef ShareAnchor = ({double left, double top, double width, double height});

/// Выбор, сохранение и отправка файлов Excel и CSV (в приложении —
/// системные окна `file_picker` и `share_plus`, в тестах — фейк).
abstract interface class TableFileGateway {
  /// Выбрать файл; отменили — `null`.
  Future<PickedTableFile?> pick();

  /// Сохранить [bytes] под именем [fileName]; `false` — отменили. Не
  /// получилось — [TableFileException].
  Future<bool> save({required String fileName, required Uint8List bytes});

  /// Отдать файл в системное окно «Поделиться» (мессенджер, почта,
  /// «Файлы»); `false` — окно закрыли. Не получилось —
  /// [TableFileException].
  Future<bool> share({
    required String fileName,
    required Uint8List bytes,
    ShareAnchor? anchor,
  });
}

/// Системное окно файлов не сработало.
class TableFileException implements Exception {
  const TableFileException(this.message);

  final String message;

  @override
  String toString() => 'TableFileException: $message';
}
