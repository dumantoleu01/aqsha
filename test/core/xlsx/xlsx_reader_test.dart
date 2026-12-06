import 'dart:io';
import 'dart:typed_data';

import 'package:aqsha/core/xlsx/xlsx_book.dart';
import 'package:aqsha/core/xlsx/xlsx_exception.dart';
import 'package:aqsha/core/xlsx/xlsx_reader.dart';
import 'package:aqsha/core/xlsx/xlsx_writer.dart';
import 'package:flutter_test/flutter_test.dart';

import 'xlsx_test_zip.dart';

Matcher throwsProblem(XlsxProblem p) => throwsA(
  isA<XlsxException>().having((XlsxException e) => e.problem, 'problem', p),
);

List<XlsxCell?> firstRow(Uint8List bytes) =>
    decodeXlsx(bytes).sheets.single.rows.first;

void main() {
  group('файлы других программ', () {
    test('LibreOffice: даты, время, текст, посчитанная формула', () {
      final XlsxBook book = decodeXlsx(
        File('test/fixtures/xlsx/libreoffice_formula.xlsx').readAsBytesSync(),
      );
      expect(book.sheets.map((XlsxSheet s) => s.name), <String>[
        'Операции',
        'Счета',
      ]);
      final List<XlsxCell?> row = book.sheets.first.rows[1];
      expect(row[0], XlsxDate(DateTime(2026, 3, 5)));
      expect(row[1], const XlsxTime(14, 7));
      expect(row[3], const XlsxNumber(-2500.5));
      expect(row[6], isNull);
      expect(row[8], const XlsxText('Әжеге сыйлық 🎁'));
      expect(row[12], const XlsxNumber(-5001), reason: 'значение, не D2*2');
    });

    test('своя книга после пересохранения в LibreOffice', () {
      final XlsxBook book = decodeXlsx(
        File(
          'test/fixtures/xlsx/libreoffice_resaved_own.xlsx',
        ).readAsBytesSync(),
      );
      expect(book.sheets.map((XlsxSheet s) => s.hidden), <bool>[false, true]);
      expect(book.sheets.first.rows.skip(1), <List<XlsxCell?>>[
        <XlsxCell?>[
          XlsxDate(DateTime(2026, 3, 5)),
          const XlsxTime(14, 7),
          const XlsxText('Расход'),
          const XlsxNumber(-2500.5),
          const XlsxText('=1+1'),
          const XlsxBool(true),
        ],
        <XlsxCell?>[
          XlsxDate(DateTime(2026, 3, 6, 9, 30)),
          null,
          const XlsxText('Доход'),
          const XlsxNumber(150000),
          const XlsxText('+77011234567'),
          const XlsxBool(false),
        ],
      ]);
      expect(book.sheet('_aqsha')?.rows.single, const <XlsxCell?>[
        XlsxText('format'),
        XlsxNumber(1),
      ]);
    });

    test('Numbers: лист-сводка первым, время — «31.12.1899 12:00»', () {
      final XlsxBook book = decodeXlsx(
        File('test/fixtures/xlsx/numbers_edited.xlsx').readAsBytesSync(),
      );
      expect(book.sheets.first.name, isNot('Операции'));
      final List<List<XlsxCell?>> ops = book.sheet('Операции')!.rows;
      expect(ops[1].take(4), <XlsxCell?>[
        XlsxDate(DateTime(2024, 5, 1)),
        const XlsxTime(12, 0),
        const XlsxText('Расход'),
        const XlsxNumber(-200),
      ]);
      expect(ops.last[8], const XlsxText('добавлено в Numbers'));
      expect(
        book.sheet('_aqsha')!.hidden,
        isFalse,
        reason: 'Numbers не прячет',
      );
    });

    test('пакет excel: формула без посчитанного значения — пусто', () {
      final XlsxBook book = decodeXlsx(
        File('test/fixtures/xlsx/excel_package.xlsx').readAsBytesSync(),
      );
      final List<XlsxCell?> row = book.sheets.first.rows[1];
      expect(row[0], XlsxDate(DateTime(2026, 3, 5)));
      expect(row[2], const XlsxText('Расход'));
      expect(row.length, lessThan(13));
    });

    test('префиксы, встроенные строки, ячейки без адреса', () {
      final Uint8List bytes = zipParts(<String, String>{
        'xl/workbook.xml':
            '<x:workbook xmlns:x="http://schemas.openxmlformats.org/spreadsheetml/2006/main" '
            'xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">'
            '<x:sheets><x:sheet name="Data" sheetId="1" r:id="rId7"/></x:sheets></x:workbook>',
        'xl/_rels/workbook.xml.rels':
            '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
            '<Relationship Id="rId7" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" '
            'Target="/xl/worksheets/data.xml"/></Relationships>',
        'xl/worksheets/data.xml':
            '<x:worksheet xmlns:x="http://schemas.openxmlformats.org/spreadsheetml/2006/main">'
            '<x:sheetData><x:row><x:c t="inlineStr"><x:is><x:t>Дата</x:t></x:is></x:c>'
            '<x:c><x:v>42</x:v></x:c><x:c t="b"><x:v>0</x:v></x:c></x:row></x:sheetData></x:worksheet>',
      });
      expect(firstRow(bytes), <XlsxCell?>[
        const XlsxText('Дата'),
        const XlsxNumber(42),
        const XlsxBool(false),
      ]);
    });

    test('rich text в общих строках без фонетики, ошибки и ISO-даты', () {
      final Uint8List bytes = zipParts(<String, String>{
        ...<String, String>{
          for (final MapEntry<String, String> e in _book.entries)
            e.key: e.value,
        },
        'xl/sharedStrings.xml':
            '<sst xmlns="$_ns"><si><r><t>Kaspi </t></r><r><rPr><b/></rPr><t>Gold</t></r>'
            '<rPh sb="0" eb="1"><t>カ</t></rPh></si></sst>',
        'xl/worksheets/sheet1.xml':
            '<worksheet xmlns="$_ns"><sheetData><row r="3">'
            '<c r="B3" t="s"><v>0</v></c><c r="C3" t="e"><v>#N/A</v></c>'
            '<c r="D3" t="d"><v>2026-03-05T14:07:00</v></c>'
            '<c r="E3" t="str"><f>A1</f><v>из формулы</v></c>'
            '</row></sheetData></worksheet>',
      });
      expect(firstRow(bytes), <XlsxCell?>[
        null,
        const XlsxText('Kaspi Gold'),
        null,
        XlsxDate(DateTime(2026, 3, 5, 14, 7)),
        const XlsxText('из формулы'),
      ]);
    });

    test('свой формат даты и книга с датами от 1904 года', () {
      final Uint8List bytes = minimalBook(
        workbookPr: 'date1904="1"',
        styles:
            '<numFmts count="1"><numFmt numFmtId="164" formatCode="dd/mm/yyyy"/></numFmts>'
            '<cellXfs count="3"><xf numFmtId="0"/><xf numFmtId="164"/><xf numFmtId="4"/></cellXfs>',
        sheetData:
            '<row r="1"><c r="A1" s="1"><v>44624</v></c><c r="B1" s="2"><v>44624</v></c></row>',
      );
      expect(firstRow(bytes), <XlsxCell?>[
        XlsxDate(DateTime(2026, 3, 5)),
        const XlsxNumber(44624),
      ]);
    });
  });

  group('что не книга', () {
    test('старый .xls и файл с паролем', () {
      final List<int> ole = <int>[
        0xD0,
        0xCF,
        0x11,
        0xE0,
        0xA1,
        0xB1,
        0x1A,
        0xE1,
      ];
      final List<int> name = <int>[
        for (final int c in 'EncryptedPackage'.codeUnits) ...<int>[c, 0],
      ];
      expect(
        () => decodeXlsx(<int>[...ole, ...List<int>.filled(100, 0)]),
        throwsProblem(XlsxProblem.legacyXls),
      );
      expect(
        () => decodeXlsx(<int>[...ole, 1, 2, ...name, 3]),
        throwsProblem(XlsxProblem.encrypted),
      );
    });

    test('не zip, zip без книги, битый XML', () {
      expect(
        () => decodeXlsx('Дата;Сумма\n'.codeUnits),
        throwsProblem(XlsxProblem.notXlsx),
      );
      expect(
        () => decodeXlsx(<int>[0x50, 0x4B, 1, 2, 3]),
        throwsProblem(XlsxProblem.notXlsx),
      );
      expect(
        () => decodeXlsx(zipParts(<String, String>{'a.txt': 'нет книги'})),
        throwsProblem(XlsxProblem.notXlsx),
      );
      expect(
        () => decodeXlsx(minimalBook(sheetData: '<row><c><v>1</v></row><<')),
        throwsProblem(XlsxProblem.notXlsx),
      );
    });

    test('пределы: размер файла, распакованное, строки', () {
      final Uint8List bytes = encodeXlsx(
        XlsxBook(<XlsxSheet>[
          XlsxSheet(
            name: 'Т',
            rows: <List<XlsxCell?>>[
              for (int i = 0; i < 50; i++) <XlsxCell?>[XlsxNumber(i)],
            ],
          ),
        ]),
      );
      expect(
        () => decodeXlsx(
          bytes,
          limits: XlsxLimits(maxFileBytes: bytes.length - 1),
        ),
        throwsProblem(XlsxProblem.tooLarge),
      );
      expect(
        () =>
            decodeXlsx(bytes, limits: const XlsxLimits(maxUnpackedBytes: 500)),
        throwsProblem(XlsxProblem.tooLarge),
      );
      expect(
        () => decodeXlsx(bytes, limits: const XlsxLimits(maxRows: 49)),
        throwsProblem(XlsxProblem.tooLarge),
      );
      expect(
        decodeXlsx(
          bytes,
          limits: const XlsxLimits(maxRows: 50),
        ).sheets.single.rows,
        hasLength(50),
      );
    });
  });
}

const String _ns = 'http://schemas.openxmlformats.org/spreadsheetml/2006/main';

/// Книга из [minimalBook] без листа и строк — их подменяет тест.
final Map<String, String> _book = <String, String>{
  '_rels/.rels':
      '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
      '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" '
      'Target="xl/workbook.xml"/></Relationships>',
  'xl/workbook.xml':
      '<workbook xmlns="$_ns" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">'
      '<sheets><sheet name="Лист1" sheetId="1" r:id="rId1"/></sheets></workbook>',
  'xl/_rels/workbook.xml.rels':
      '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
      '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" '
      'Target="worksheets/sheet1.xml"/>'
      '<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/sharedStrings" '
      'Target="sharedStrings.xml"/></Relationships>',
};
