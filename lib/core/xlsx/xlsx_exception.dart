/// Почему файл не прочитать как книгу Excel.
enum XlsxProblem {
  /// Не `.xlsx` (не zip, нет книги внутри, битый XML).
  notXlsx,

  /// Старый формат `.xls` (Excel 97–2003).
  legacyXls,

  /// Книга защищена паролем.
  encrypted,

  /// Больше пределов [XlsxLimits].
  tooLarge,
}

/// Файл не прочитан: причина — [problem].
class XlsxException implements Exception {
  const XlsxException(this.problem, [this.detail = '']);

  final XlsxProblem problem;
  final String detail;

  @override
  String toString() => 'XlsxException(${problem.name}) $detail';
}

/// Пределы чтения — защита от огромных и «раздутых» файлов: xlsx — это
/// zip, и маленький файл может распаковаться в гигабайты.
class XlsxLimits {
  const XlsxLimits({
    this.maxFileBytes = 20 * 1024 * 1024,
    this.maxUnpackedBytes = 200 * 1024 * 1024,
    this.maxRows = 100000,
  });

  /// Размер файла.
  final int maxFileBytes;

  /// Сколько всего распакованных байтов читаем (книга, строки, листы).
  final int maxUnpackedBytes;

  /// Строк на лист (пустые не считаются).
  final int maxRows;
}
