/// Чтение служебных частей книги: связи, список листов, стили дат, общие
/// строки. Чужие файлы пишут их по-разному — с префиксами (`x:sheet`),
/// абсолютными и относительными путями, rich text в строках.
library;

import 'package:path/path.dart' as p;
import 'package:xml/xml_events.dart';

import 'xlsx_serial_date.dart';
import 'xlsx_xml.dart';

/// Связь части: тип (хвост URI, `worksheet`) и путь внутри zip.
typedef XlsxRelation = ({String type, String path});

/// Связи из `.rels` по номеру `rId`. Пути — от корня zip, без `/` в начале.
Map<String, XlsxRelation> readXlsxRelations(String xml, String baseDir) {
  final Map<String, XlsxRelation> out = <String, XlsxRelation>{};
  for (final XmlEvent e in xmlEvents(xml)) {
    if (e is! XmlStartElementEvent || xmlLocal(e.name) != 'Relationship') {
      continue;
    }
    final String? id = xmlAttr(e, 'Id');
    final String? target = xmlAttr(e, 'Target');
    if (id == null || target == null) continue;
    if (xmlAttr(e, 'TargetMode') == 'External') continue;
    final String type = (xmlAttr(e, 'Type') ?? '').split('/').last;
    out[id] = (type: type, path: xlsxResolvePath(baseDir, target));
  }
  return out;
}

/// Путь [target] относительно папки [baseDir]; `/` в начале — от корня.
String xlsxResolvePath(String baseDir, String target) {
  if (target.startsWith('/')) return p.posix.normalize(target.substring(1));
  return p.posix.normalize(p.posix.join(baseDir, target));
}

/// Лист в книге: имя, номер связи, скрыт ли.
typedef XlsxSheetEntry = ({String name, String relationId, bool hidden});

/// Листы по порядку и система дат книги.
({List<XlsxSheetEntry> sheets, bool date1904}) readXlsxWorkbook(String xml) {
  final List<XlsxSheetEntry> sheets = <XlsxSheetEntry>[];
  bool date1904 = false;
  for (final XmlEvent e in xmlEvents(xml)) {
    if (e is! XmlStartElementEvent) continue;
    switch (xmlLocal(e.name)) {
      case 'workbookPr':
        final String flag = (xmlAttr(e, 'date1904') ?? '').toLowerCase();
        date1904 = flag == '1' || flag == 'true';
      case 'sheet':
        final String? id = xmlAttr(e, 'id');
        if (id == null) continue;
        final String state = xmlAttr(e, 'state') ?? 'visible';
        sheets.add((
          name: xmlAttr(e, 'name') ?? '',
          relationId: id,
          hidden: state != 'visible',
        ));
    }
  }
  return (sheets: sheets, date1904: date1904);
}

/// Для каждого стиля ячейки (`cellXfs`, по порядку) — дата ли это.
List<bool> readXlsxDateStyles(String xml) {
  final Map<int, String> custom = <int, String>{};
  final List<bool> styles = <bool>[];
  bool inCellXfs = false;
  for (final XmlEvent e in xmlEvents(xml)) {
    if (e is XmlEndElementEvent && xmlLocal(e.name) == 'cellXfs') {
      inCellXfs = false;
    }
    if (e is! XmlStartElementEvent) continue;
    switch (xmlLocal(e.name)) {
      case 'numFmt':
        final int? id = int.tryParse(xmlAttr(e, 'numFmtId') ?? '');
        if (id != null) custom[id] = xmlAttr(e, 'formatCode') ?? '';
      case 'cellXfs':
        inCellXfs = !e.isSelfClosing;
      case 'xf' when inCellXfs:
        final int id = int.tryParse(xmlAttr(e, 'numFmtId') ?? '') ?? 0;
        styles.add(isXlsxDateFormat(id, custom[id]));
    }
  }
  return styles;
}

/// Общие строки по порядку: все `<t>` внутри `<si>` подряд (rich text),
/// кроме фонетических подсказок `<rPh>`.
List<String> readXlsxSharedStrings(String xml) {
  final List<String> strings = <String>[];
  final StringBuffer current = StringBuffer();
  bool inItem = false;
  bool inText = false;
  int phonetic = 0;
  for (final XmlEvent e in xmlEvents(xml)) {
    switch (e) {
      case XmlStartElementEvent():
        final String name = xmlLocal(e.name);
        if (name == 'si') {
          current.clear();
          inItem = !e.isSelfClosing;
          if (e.isSelfClosing) strings.add('');
        }
        if (name == 'rPh' && !e.isSelfClosing) phonetic++;
        if (name == 't' && !e.isSelfClosing) inText = inItem;
      case XmlEndElementEvent():
        final String name = xmlLocal(e.name);
        if (name == 't') inText = false;
        if (name == 'rPh') phonetic--;
        if (name == 'si') {
          strings.add(current.toString());
          inItem = false;
        }
      case XmlTextEvent() when inText && phonetic == 0:
        current.write(e.value);
      case XmlCDATAEvent() when inText && phonetic == 0:
        current.write(e.value);
      default:
        break;
    }
  }
  return strings;
}
