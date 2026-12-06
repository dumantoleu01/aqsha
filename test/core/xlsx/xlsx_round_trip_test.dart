import 'dart:typed_data';

import 'package:aqsha/core/xlsx/xlsx_book.dart';
import 'package:aqsha/core/xlsx/xlsx_reader.dart';
import 'package:aqsha/core/xlsx/xlsx_writer.dart';
import 'package:flutter_test/flutter_test.dart';

XlsxBook roundTrip(XlsxBook book) => decodeXlsx(encodeXlsx(book));

void main() {
  test('каждый тип ячейки возвращается тем же', () {
    final List<XlsxCell?> row = <XlsxCell?>[
      const XlsxText('Әжеге сыйлық 🎁'),
      const XlsxNumber(150000),
      const XlsxNumber(-2500.5, money: true),
      XlsxDate(DateTime(2026, 3, 5)),
      XlsxDate(DateTime(2026, 3, 5, 14, 7)),
      const XlsxTime(14, 7),
      const XlsxBool(true),
      null,
      const XlsxText('после пустой'),
    ];
    final XlsxBook back = roundTrip(
      XlsxBook(<XlsxSheet>[
        XlsxSheet(name: 'Операции', rows: <List<XlsxCell?>>[row]),
      ]),
    );
    expect(back.sheets.single.name, 'Операции');
    expect(back.sheets.single.rows.single, row);
  });

  test('текст, похожий на формулу, число или с пробелами, — текст', () {
    const List<String> tricky = <String>[
      '=1+1',
      '+77011234567',
      ' 007 ',
      '<b>&amp;"кавычки"',
      'строка 1\nстрока 2',
      '-5',
    ];
    final XlsxBook back = roundTrip(
      XlsxBook(<XlsxSheet>[
        XlsxSheet(
          name: 'Т',
          rows: <List<XlsxCell?>>[
            for (final String s in tricky) <XlsxCell?>[XlsxText(s)],
          ],
        ),
      ]),
    );
    expect(back.sheets.single.rows, <List<XlsxCell?>>[
      for (final String s in tricky) <XlsxCell?>[XlsxText(s)],
    ]);
  });

  test('запрещённые в XML символы убираются, длинный текст обрезается', () {
    final XlsxBook back = roundTrip(
      XlsxBook(<XlsxSheet>[
        XlsxSheet(
          name: 'Т',
          rows: <List<XlsxCell?>>[
            <XlsxCell?>[const XlsxText('a\u0001b\u0008c')],
            <XlsxCell?>[XlsxText('x' * 40000)],
          ],
        ),
      ]),
    );
    expect(back.sheets.single.rows[0].single, const XlsxText('abc'));
    final XlsxText long = back.sheets.single.rows[1].single! as XlsxText;
    expect(long.value.length, 32767);
  });

  test('скрытый лист остаётся скрытым, пустые строки пропускаются', () {
    final XlsxBook back = roundTrip(
      const XlsxBook(<XlsxSheet>[
        XlsxSheet(
          name: 'Данные',
          header: true,
          rows: <List<XlsxCell?>>[
            <XlsxCell?>[XlsxText('Тип')],
            <XlsxCell?>[],
            <XlsxCell?>[XlsxText('Расход')],
          ],
          lists: <XlsxList>[
            XlsxList(0, <String>['Расход', 'Доход']),
          ],
        ),
        XlsxSheet(
          name: '_aqsha',
          hidden: true,
          rows: <List<XlsxCell?>>[
            <XlsxCell?>[XlsxText('format'), XlsxNumber(1)],
          ],
        ),
      ]),
    );
    expect(back.sheets.map((XlsxSheet s) => s.hidden), <bool>[false, true]);
    expect(back.sheets.first.rows, hasLength(2));
    expect(back.sheet('_AQSHA')?.rows.single.last, const XlsxNumber(1));
  });

  test('имена листов: без запрещённых знаков, до 31 символа, разные', () {
    final List<String> names = xlsxSheetNames(const <XlsxSheet>[
      XlsxSheet(name: 'Март/Апрель: [итог]?', rows: <List<XlsxCell?>>[]),
      XlsxSheet(
        name: 'Очень длинное имя листа больше тридцати одного',
        rows: <List<XlsxCell?>>[],
      ),
      XlsxSheet(
        name: 'Очень длинное имя листа больше тридцати одного',
        rows: <List<XlsxCell?>>[],
      ),
      XlsxSheet(name: '  ', rows: <List<XlsxCell?>>[]),
      XlsxSheet(name: "'Итог'", rows: <List<XlsxCell?>>[]),
    ]);
    expect(names[0], 'Март Апрель   итог');
    expect(names[1].length, 31);
    expect(names[2], endsWith(' (2)'));
    expect(names[2].length, 31);
    expect(names[3], 'Sheet4');
    expect(names[4], 'Итог');
  });

  test('пустая книга — один пустой лист', () {
    final Uint8List bytes = encodeXlsx(const XlsxBook(<XlsxSheet>[]));
    final XlsxBook back = decodeXlsx(bytes);
    expect(back.sheets, hasLength(1));
    expect(back.sheets.single.rows, isEmpty);
  });
}
