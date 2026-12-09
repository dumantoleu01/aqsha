import 'dart:typed_data';

/// Достаёт текст из PDF-выписки.
abstract interface class StatementTextReader {
  /// Текст всех страниц; PDF битый — [StatementTextException]. В скане
  /// (картинке) текста нет — пустая строка.
  String extractFromPdf(Uint8List bytes);
}

/// PDF не открылся.
class StatementTextException implements Exception {
  const StatementTextException(this.message);

  final String message;

  @override
  String toString() => 'StatementTextException: $message';
}
