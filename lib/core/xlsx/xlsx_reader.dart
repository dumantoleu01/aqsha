import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:path/path.dart' as p;
import 'package:xml/xml.dart';

import 'xlsx_book.dart';
import 'xlsx_exception.dart';
import 'xlsx_parts_reader.dart';
import 'xlsx_sheet_reader.dart';

/// Байты `.xlsx` → книга со всеми листами (и скрытыми). Синхронно: большой
/// файл читать в изоляте (`Isolate.run`).
///
/// Не книга — [XlsxException]: старый `.xls`, файл с паролем, не zip или
/// битый XML, больше [limits].
XlsxBook decodeXlsx(List<int> bytes, {XlsxLimits limits = const XlsxLimits()}) {
  if (bytes.length > limits.maxFileBytes) {
    throw const XlsxException(XlsxProblem.tooLarge, 'file');
  }
  if (_startsWith(bytes, _ole)) {
    // И старый .xls, и xlsx с паролем — контейнер OLE; у второго внутри
    // поток «EncryptedPackage».
    throw XlsxException(
      _containsUtf16(bytes, 'EncryptedPackage')
          ? XlsxProblem.encrypted
          : XlsxProblem.legacyXls,
    );
  }
  if (!_startsWith(bytes, const <int>[0x50, 0x4B])) {
    throw const XlsxException(XlsxProblem.notXlsx, 'not zip');
  }
  try {
    return _Package(ZipDecoder().decodeBytes(bytes), limits).read();
  } on ArchiveException catch (e) {
    throw XlsxException(XlsxProblem.notXlsx, e.message);
  } on XmlException catch (e) {
    throw XlsxException(XlsxProblem.notXlsx, e.message);
  }
}

const List<int> _ole = <int>[0xD0, 0xCF, 0x11, 0xE0, 0xA1, 0xB1, 0x1A, 0xE1];

bool _startsWith(List<int> bytes, List<int> prefix) {
  if (bytes.length < prefix.length) return false;
  for (int i = 0; i < prefix.length; i++) {
    if (bytes[i] != prefix[i]) return false;
  }
  return true;
}

/// Есть ли в байтах [ascii] в UTF-16LE (так OLE хранит имена потоков).
bool _containsUtf16(List<int> bytes, String ascii) {
  final List<int> needle = <int>[
    for (final int c in ascii.codeUnits) ...<int>[c, 0],
  ];
  outer:
  for (int i = 0; i + needle.length <= bytes.length; i++) {
    for (int j = 0; j < needle.length; j++) {
      if (bytes[i + j] != needle[j]) continue outer;
    }
    return true;
  }
  return false;
}

/// Распакованный zip: части по путям и счётчик распакованного.
class _Package {
  _Package(this._zip, this._limits);

  final Archive _zip;
  final XlsxLimits _limits;
  int _unpacked = 0;

  XlsxBook read() {
    final String root = _text('_rels/.rels') ?? '';
    final String workbookPath =
        readXlsxRelations(root, '').values
            .where((XlsxRelation r) => r.type == 'officeDocument')
            .firstOrNull
            ?.path ??
        'xl/workbook.xml';
    final String? workbookXml = _text(workbookPath);
    if (workbookXml == null) {
      throw const XlsxException(XlsxProblem.notXlsx, 'no workbook');
    }
    final String dir = p.posix.dirname(workbookPath);
    final String relsPath = p.posix.join(
      dir,
      '_rels',
      '${p.posix.basename(workbookPath)}.rels',
    );
    final Map<String, XlsxRelation> rels = readXlsxRelations(
      _text(relsPath) ?? '',
      dir,
    );
    String? part(String type) =>
        rels.values.where((XlsxRelation r) => r.type == type).firstOrNull?.path;

    final ({List<XlsxSheetEntry> sheets, bool date1904}) book =
        readXlsxWorkbook(workbookXml);
    final XlsxSheetContext ctx = XlsxSheetContext(
      strings: readXlsxSharedStrings(_text(part('sharedStrings')) ?? ''),
      dateStyles: readXlsxDateStyles(_text(part('styles')) ?? ''),
      date1904: book.date1904,
      maxRows: _limits.maxRows,
    );
    return XlsxBook(<XlsxSheet>[
      for (final XlsxSheetEntry s in book.sheets)
        XlsxSheet(
          name: s.name,
          hidden: s.hidden,
          rows: readXlsxSheetRows(_text(rels[s.relationId]?.path) ?? '', ctx),
        ),
    ]);
  }

  /// Текст части [path] (имена в zip сравниваются и без учёта регистра);
  /// нет — `null`.
  String? _text(String? path) {
    if (path == null) return null;
    final ArchiveFile? file = _zip.findFile(path) ?? _caseInsensitive(path);
    if (file == null || !file.isFile) return null;
    _unpacked += file.size;
    if (_unpacked > _limits.maxUnpackedBytes) {
      throw const XlsxException(XlsxProblem.tooLarge, 'unpacked');
    }
    return utf8.decode(file.content, allowMalformed: true);
  }

  ArchiveFile? _caseInsensitive(String path) {
    final String key = path.toLowerCase();
    for (final ArchiveFile f in _zip.files) {
      if (f.name.toLowerCase() == key) return f;
    }
    return null;
  }
}
