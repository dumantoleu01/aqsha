import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';

import 'xlsx_book.dart';
import 'xlsx_package.dart';
import 'xlsx_sheet_writer.dart';

/// Книга [book] → байты `.xlsx`. Синхронно: большую книгу собирать в
/// изоляте (`Isolate.run`), иначе экран замрёт.
Uint8List encodeXlsx(XlsxBook book) {
  final List<XlsxSheet> sheets = book.sheets.isEmpty
      ? const <XlsxSheet>[XlsxSheet(name: 'Sheet1', rows: <List<XlsxCell?>>[])]
      : book.sheets;
  final List<String> names = xlsxSheetNames(sheets);
  final int found = sheets.indexWhere((XlsxSheet s) => !s.hidden);
  final int active = found < 0 ? 0 : found;
  final XlsxSharedStrings strings = XlsxSharedStrings();
  final List<String> sheetXml = <String>[
    for (int i = 0; i < sheets.length; i++)
      xlsxSheetXml(sheets[i], strings, selected: i == active),
  ];

  final Archive zip = Archive();
  void add(String name, String text) =>
      zip.addFile(ArchiveFile.bytes(name, utf8.encode(text)));
  add('[Content_Types].xml', xlsxContentTypes(sheets.length));
  add('_rels/.rels', xlsxRootRels);
  add('docProps/core.xml', xlsxCore);
  add('docProps/app.xml', xlsxApp);
  add('xl/workbook.xml', xlsxWorkbook(sheets, names, active));
  add('xl/_rels/workbook.xml.rels', xlsxWorkbookRels(sheets.length));
  add('xl/styles.xml', xlsxStyles);
  add('xl/sharedStrings.xml', strings.toXml());
  for (int i = 0; i < sheets.length; i++) {
    add('xl/worksheets/sheet${i + 1}.xml', sheetXml[i]);
  }
  return ZipEncoder().encodeBytes(zip);
}

/// Имена листов, которые примет Excel: без `[ ] : * ? / \`, без апострофа
/// по краям, до 31 символа, разные без учёта регистра; пустое —
/// «Sheet N».
List<String> xlsxSheetNames(List<XlsxSheet> sheets) {
  final Set<String> taken = <String>{};
  final List<String> names = <String>[];
  for (int i = 0; i < sheets.length; i++) {
    String name = sheets[i].name
        .replaceAll(RegExp(r'[\[\]:*?/\\]'), ' ')
        .replaceAll(RegExp(r"^'+|'+$"), '')
        .trim();
    if (name.isEmpty) name = 'Sheet${i + 1}';
    name = _clip(name, 31);
    String unique = name;
    for (int n = 2; !taken.add(unique.toLowerCase()); n++) {
      unique = '${_clip(name, 31 - ' ($n)'.length)} ($n)';
    }
    names.add(unique);
  }
  return names;
}

String _clip(String s, int max) => s.length > max ? s.substring(0, max) : s;
