/// Служебные части книги xlsx: типы содержимого, связи, книга, стили,
/// свойства документа. Листы и строки — в `xlsx_sheet_writer.dart`.
library;

import 'xlsx_book.dart';
import 'xlsx_serial_date.dart';
import 'xlsx_xml.dart';

const String xlsxHead =
    '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>\n';
const String xlsxMainNs =
    'http://schemas.openxmlformats.org/spreadsheetml/2006/main';
const String xlsxRelNs =
    'http://schemas.openxmlformats.org/officeDocument/2006/relationships';
const String _pkgRelNs =
    'http://schemas.openxmlformats.org/package/2006/relationships';
const String _ct = 'application/vnd.openxmlformats-officedocument';

/// Стили ячеек — индексы в `cellXfs` из [xlsxStyles].
abstract final class XlsxStyle {
  static const int plain = 0;
  static const int header = 1;
  static const int date = 2;
  static const int time = 3;
  static const int money = 4;
  static const int dateTime = 5;
}

String xlsxContentTypes(int sheets) => <String>[
  '$xlsxHead<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">',
  '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>',
  '<Default Extension="xml" ContentType="application/xml"/>',
  '<Override PartName="/xl/workbook.xml" ContentType="$_ct.spreadsheetml.sheet.main+xml"/>',
  for (int i = 1; i <= sheets; i++)
    '<Override PartName="/xl/worksheets/sheet$i.xml" ContentType="$_ct.spreadsheetml.worksheet+xml"/>',
  '<Override PartName="/xl/styles.xml" ContentType="$_ct.spreadsheetml.styles+xml"/>',
  '<Override PartName="/xl/sharedStrings.xml" ContentType="$_ct.spreadsheetml.sharedStrings+xml"/>',
  '<Override PartName="/docProps/core.xml" ContentType="application/vnd.openxmlformats-package.core-properties+xml"/>',
  '<Override PartName="/docProps/app.xml" ContentType="$_ct.extended-properties+xml"/>',
  '</Types>',
].join();

const String xlsxRootRels =
    '$xlsxHead<Relationships xmlns="$_pkgRelNs">'
    '<Relationship Id="rId1" Type="$xlsxRelNs/officeDocument" Target="xl/workbook.xml"/>'
    '<Relationship Id="rId2" Type="$_pkgRelNs/metadata/core-properties" Target="docProps/core.xml"/>'
    '<Relationship Id="rId3" Type="$xlsxRelNs/extended-properties" Target="docProps/app.xml"/>'
    '</Relationships>';

const String xlsxCore =
    '$xlsxHead<cp:coreProperties xmlns:cp="http://schemas.openxmlformats.org/package/2006/metadata/core-properties" '
    'xmlns:dc="http://purl.org/dc/elements/1.1/"><dc:creator>Aqsha</dc:creator></cp:coreProperties>';

const String xlsxApp =
    '$xlsxHead<Properties xmlns="http://schemas.openxmlformats.org/officeDocument/2006/extended-properties">'
    '<Application>Aqsha</Application></Properties>';

/// Книга: листы по порядку ([names] — уже проверенные имена), активный
/// [active], диапазоны автофильтров (Excel хранит их именем
/// `_xlnm._FilterDatabase`).
String xlsxWorkbook(List<XlsxSheet> sheets, List<String> names, int active) {
  final StringBuffer out = StringBuffer(xlsxHead)
    ..write('<workbook xmlns="$xlsxMainNs" xmlns:r="$xlsxRelNs">')
    ..write('<bookViews><workbookView activeTab="$active"/></bookViews>')
    ..write('<sheets>');
  for (int i = 0; i < sheets.length; i++) {
    final String state = sheets[i].hidden && i != active
        ? ' state="hidden"'
        : '';
    out.write(
      '<sheet name="${xmlAttribute(names[i])}" sheetId="${i + 1}"$state '
      'r:id="rId${i + 1}"/>',
    );
  }
  out.write('</sheets>');
  final List<String> filters = <String>[
    for (int i = 0; i < sheets.length; i++)
      if (xlsxFilterRange(sheets[i]) case final String range)
        '<definedName name="_xlnm._FilterDatabase" localSheetId="$i" '
            'hidden="1">${xmlText(_absolute(names[i], range))}</definedName>',
  ];
  if (filters.isNotEmpty) {
    out.write('<definedNames>${filters.join()}</definedNames>');
  }
  out.write('</workbook>');
  return out.toString();
}

/// Диапазон автофильтра `A1:K20`: у листа есть шапка и строки.
String? xlsxFilterRange(XlsxSheet sheet) {
  if (!sheet.header || sheet.rows.isEmpty) return null;
  final int width = sheet.rows.fold(
    0,
    (int w, List<XlsxCell?> r) => r.length > w ? r.length : w,
  );
  if (width == 0) return null;
  return 'A1:${xlsxColumnName(width - 1)}${sheet.rows.length}';
}

/// `'Операции'!$A$1:$K$20`.
String _absolute(String sheet, String range) {
  final String cells = range
      .split(':')
      .map(
        (String c) => c.replaceAllMapped(
          RegExp(r'([A-Z]+)(\d+)'),
          (Match m) => '\$${m[1]}\$${m[2]}',
        ),
      )
      .join(':');
  return "'${sheet.replaceAll("'", "''")}'!$cells";
}

String xlsxWorkbookRels(int sheets) => <String>[
  '$xlsxHead<Relationships xmlns="$_pkgRelNs">',
  for (int i = 1; i <= sheets; i++)
    '<Relationship Id="rId$i" Type="$xlsxRelNs/worksheet" Target="worksheets/sheet$i.xml"/>',
  '<Relationship Id="rId${sheets + 1}" Type="$xlsxRelNs/styles" Target="styles.xml"/>',
  '<Relationship Id="rId${sheets + 2}" Type="$xlsxRelNs/sharedStrings" Target="sharedStrings.xml"/>',
  '</Relationships>',
].join();

/// Встроенные форматы: 14 — дата, 20 — ч:мм, 4 — `#,##0.00`, 22 — дата и
/// время. Excel показывает их по языку системы («05.03.2026», «2 500,50»).
const String xlsxStyles =
    '$xlsxHead<styleSheet xmlns="$xlsxMainNs">'
    '<fonts count="2">'
    '<font><sz val="11"/><name val="Calibri"/><family val="2"/></font>'
    '<font><b/><sz val="11"/><name val="Calibri"/><family val="2"/></font>'
    '</fonts>'
    '<fills count="3">'
    '<fill><patternFill patternType="none"/></fill>'
    '<fill><patternFill patternType="gray125"/></fill>'
    '<fill><patternFill patternType="solid"><fgColor rgb="FFEDEFF2"/><bgColor indexed="64"/></patternFill></fill>'
    '</fills>'
    '<borders count="1"><border><left/><right/><top/><bottom/><diagonal/></border></borders>'
    '<cellStyleXfs count="1"><xf numFmtId="0" fontId="0" fillId="0" borderId="0"/></cellStyleXfs>'
    '<cellXfs count="6">'
    '<xf numFmtId="0" fontId="0" fillId="0" borderId="0" xfId="0"/>'
    '<xf numFmtId="0" fontId="1" fillId="2" borderId="0" xfId="0" applyFont="1" applyFill="1"/>'
    '<xf numFmtId="14" fontId="0" fillId="0" borderId="0" xfId="0" applyNumberFormat="1"/>'
    '<xf numFmtId="20" fontId="0" fillId="0" borderId="0" xfId="0" applyNumberFormat="1"/>'
    '<xf numFmtId="4" fontId="0" fillId="0" borderId="0" xfId="0" applyNumberFormat="1"/>'
    '<xf numFmtId="22" fontId="0" fillId="0" borderId="0" xfId="0" applyNumberFormat="1"/>'
    '</cellXfs>'
    '<cellStyles count="1"><cellStyle name="Normal" xfId="0" builtinId="0"/></cellStyles>'
    '</styleSheet>';
