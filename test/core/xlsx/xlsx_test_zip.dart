import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';

/// Zip из частей «путь → текст» — чтобы собрать в тесте книгу так, как её
/// пишут чужие программы.
Uint8List zipParts(Map<String, String> parts) {
  final Archive zip = Archive();
  for (final MapEntry<String, String> p in parts.entries) {
    zip.addFile(ArchiveFile.bytes(p.key, utf8.encode(p.value)));
  }
  return ZipEncoder().encodeBytes(zip);
}

const String _main =
    'http://schemas.openxmlformats.org/spreadsheetml/2006/main';
const String _rel =
    'http://schemas.openxmlformats.org/officeDocument/2006/relationships';
const String _pkg =
    'http://schemas.openxmlformats.org/package/2006/relationships';

/// Минимальная книга с одним листом [sheetData] (содержимое `<sheetData>`),
/// общими строками [strings] и своими стилями [styles] (содержимое
/// `<styleSheet>`); [workbookPr] — атрибуты `<workbookPr>`.
Uint8List minimalBook({
  required String sheetData,
  List<String> strings = const <String>[],
  String styles = '',
  String workbookPr = '',
}) => zipParts(<String, String>{
  '_rels/.rels':
      '<Relationships xmlns="$_pkg"><Relationship Id="rId1" '
      'Type="$_rel/officeDocument" Target="xl/workbook.xml"/></Relationships>',
  'xl/workbook.xml':
      '<workbook xmlns="$_main" xmlns:r="$_rel"><workbookPr $workbookPr/>'
      '<sheets><sheet name="Лист1" sheetId="1" r:id="rId1"/></sheets>'
      '</workbook>',
  'xl/_rels/workbook.xml.rels':
      '<Relationships xmlns="$_pkg">'
      '<Relationship Id="rId1" Type="$_rel/worksheet" Target="worksheets/sheet1.xml"/>'
      '<Relationship Id="rId2" Type="$_rel/sharedStrings" Target="sharedStrings.xml"/>'
      '<Relationship Id="rId3" Type="$_rel/styles" Target="styles.xml"/>'
      '</Relationships>',
  'xl/sharedStrings.xml':
      '<sst xmlns="$_main">'
      '${strings.map((String s) => '<si><t>$s</t></si>').join()}</sst>',
  'xl/styles.xml': '<styleSheet xmlns="$_main">$styles</styleSheet>',
  'xl/worksheets/sheet1.xml':
      '<worksheet xmlns="$_main"><sheetData>$sheetData</sheetData></worksheet>',
});
