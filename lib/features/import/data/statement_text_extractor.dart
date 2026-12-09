import 'dart:typed_data';

import 'package:injectable/injectable.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

import '../domain/statement_text_reader.dart';

/// Извлекает текст из PDF-выписки (`syncfusion_flutter_pdf`).
@LazySingleton(as: StatementTextReader)
class StatementTextExtractor implements StatementTextReader {
  @override
  String extractFromPdf(Uint8List bytes) {
    final PdfDocument document;
    try {
      document = PdfDocument(inputBytes: bytes);
    } on ArgumentError catch (e) {
      throw StatementTextException('$e');
    } on StateError catch (e) {
      throw StatementTextException(e.message);
    } on FormatException catch (e) {
      throw StatementTextException(e.message);
    }
    try {
      return PdfTextExtractor(document).extractText();
    } finally {
      document.dispose();
    }
  }
}
