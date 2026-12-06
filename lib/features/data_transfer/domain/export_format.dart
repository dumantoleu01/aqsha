/// В каком формате выгружать: книга Excel со всеми данными или CSV только
/// с операциями.
enum ExportFormat {
  xlsx('xlsx'),
  csv('csv');

  const ExportFormat(this.extension);

  /// Расширение файла без точки.
  final String extension;
}
