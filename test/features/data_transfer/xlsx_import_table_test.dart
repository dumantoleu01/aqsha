import 'dart:convert';

import 'package:aqsha/core/xlsx/xlsx_book.dart';
import 'package:aqsha/core/xlsx/xlsx_reader.dart';
import 'package:aqsha/core/xlsx/xlsx_writer.dart';
import 'package:aqsha/features/data_transfer/domain/cell_parsers.dart';
import 'package:aqsha/features/data_transfer/domain/import_table.dart';
import 'package:aqsha/features/data_transfer/domain/table_file_reader.dart';
import 'package:aqsha/features/data_transfer/domain/xlsx_import_table.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ячейка → текст для разбора', () {
    test('дата, время, деньги, целые, да/нет', () {
      expect(xlsxCellText(XlsxDate(DateTime(2026, 3, 5))), '05.03.2026');
      expect(
        xlsxCellText(XlsxDate(DateTime(2026, 3, 5, 9, 7))),
        '05.03.2026 09:07',
      );
      expect(xlsxCellText(const XlsxTime(9, 7)), '09:07');
      expect(xlsxCellText(const XlsxNumber(-2500.5)), '-2500.50');
      expect(xlsxCellText(const XlsxNumber(150000)), '150000');
      expect(xlsxCellText(const XlsxNumber(77011234567)), '77011234567');
      expect(xlsxCellText(const XlsxBool(true)), '1');
      expect(xlsxCellText(null), '');
    });

    test('три знака после точки — округление, а не тысячи', () {
      expect(xlsxCellText(const XlsxNumber(12.345)), '12.35');
      expect(
        parseCellAmountMinor(xlsxCellText(const XlsxNumber(12.345))),
        1235,
      );
      expect(
        parseCellAmountMinor(xlsxCellText(const XlsxNumber(-2500.5))),
        -250050,
      );
      expect(
        parseCellAmountMinor(xlsxCellText(const XlsxNumber(150000))),
        15000000,
      );
    });
  });

  group('лист и шапка', () {
    test('лист «Операции» — даже не первый', () {
      final ImportTable table = importTableFromXlsx(
        const XlsxBook(<XlsxSheet>[
          XlsxSheet(
            name: 'Счета',
            rows: <List<XlsxCell?>>[
              <XlsxCell?>[XlsxText('Название'), XlsxText('Тип')],
            ],
          ),
          XlsxSheet(
            name: 'Операции',
            rows: <List<XlsxCell?>>[
              <XlsxCell?>[XlsxText('Дата'), XlsxText('Сумма')],
              <XlsxCell?>[XlsxText('05.03.2026'), XlsxNumber(-100)],
            ],
          ),
        ]),
        operationSheets: const <OperationSheet>[
          OperationSheet('Операции'),
          OperationSheet('Операциялар'),
        ],
      )!;
      expect(table.headers, <String>['Дата', 'Сумма']);
      expect(table.rows, <List<String>>[
        <String>['05.03.2026', '-100'],
      ]);
      expect(table.encoding, isNull);
      expect(table.format, TableFileFormat.xlsx);
    });

    test(
      '«Расходы», «Доходы», «Переводы» — подряд; пустой «Тип» — по листу',
      () {
        XlsxSheet sheet(String name, List<List<XlsxCell?>> rows) => XlsxSheet(
          name: name,
          rows: <List<XlsxCell?>>[
            const <XlsxCell?>[
              XlsxText('Дата'),
              XlsxText('Тип'),
              XlsxText('Сумма'),
            ],
            ...rows,
          ],
        );
        final ImportTable table = importTableFromXlsx(
          XlsxBook(<XlsxSheet>[
            sheet('Расходы', <List<XlsxCell?>>[
              const <XlsxCell?>[
                XlsxText('05.03.2026'),
                XlsxText('Расход'),
                XlsxNumber(100),
              ],
              const <XlsxCell?>[XlsxText('06.03.2026'), null, XlsxNumber(200)],
            ]),
            sheet('Доходы', <List<XlsxCell?>>[
              const <XlsxCell?>[XlsxText('07.03.2026'), null, XlsxNumber(300)],
            ]),
            const XlsxSheet(
              name: 'Переводы',
              rows: <List<XlsxCell?>>[
                <XlsxCell?>[XlsxText('Другая'), XlsxText('шапка')],
                <XlsxCell?>[XlsxText('x'), XlsxText('y')],
              ],
            ),
          ]),
          operationSheets: const <OperationSheet>[
            OperationSheet('Расходы', typeLabel: 'Расход', typeHeader: 'Тип'),
            OperationSheet('Доходы', typeLabel: 'Доход', typeHeader: 'Тип'),
            OperationSheet('Переводы', typeLabel: 'Перевод', typeHeader: 'Тип'),
          ],
        )!;
        expect(table.rows, <List<String>>[
          <String>['05.03.2026', 'Расход', '100'],
          <String>['06.03.2026', 'Расход', '200'],
          <String>['07.03.2026', 'Доход', '300'],
        ]);
      },
    );

    test('чужая книга: шапка ниже заголовка выписки, скрытые листы мимо', () {
      final ImportTable table = importTableFromXlsx(
        XlsxBook(<XlsxSheet>[
          const XlsxSheet(
            name: 'служебный',
            hidden: true,
            rows: <List<XlsxCell?>>[
              <XlsxCell?>[XlsxText('a'), XlsxText('b'), XlsxText('c')],
            ],
          ),
          XlsxSheet(
            name: 'Выписка',
            rows: <List<XlsxCell?>>[
              const <XlsxCell?>[XlsxText('Выписка по карте')],
              const <XlsxCell?>[XlsxText('Период:'), XlsxText('март')],
              const <XlsxCell?>[
                XlsxText('Дата'),
                XlsxText('Сумма'),
                XlsxText('Описание'),
                null,
              ],
              <XlsxCell?>[
                XlsxDate(DateTime(2026, 3, 5)),
                const XlsxNumber(-2500.5),
                const XlsxText('Magnum'),
              ],
            ],
          ),
        ]),
      )!;
      expect(table.headers, <String>['Дата', 'Сумма', 'Описание']);
      expect(table.rows.single, <String>['05.03.2026', '-2500.50', 'Magnum']);
    });

    test('нет листа с двумя колонками — null', () {
      expect(
        importTableFromXlsx(
          const XlsxBook(<XlsxSheet>[
            XlsxSheet(
              name: 'Т',
              rows: <List<XlsxCell?>>[
                <XlsxCell?>[XlsxText('одна колонка')],
              ],
            ),
          ]),
        ),
        isNull,
      );
    });
  });

  test('формат файла — по первым байтам', () async {
    final List<int> xlsx = encodeXlsx(
      const XlsxBook(<XlsxSheet>[
        XlsxSheet(
          name: 'Операции',
          rows: <List<XlsxCell?>>[
            <XlsxCell?>[XlsxText('Дата'), XlsxText('Сумма')],
            <XlsxCell?>[XlsxText('05.03.2026'), XlsxNumber(1)],
          ],
        ),
      ]),
    );
    expect(looksLikeExcel(xlsx), isTrue);
    expect(looksLikeExcel(utf8.encode('Дата;Сумма')), isFalse);
    final TableFileContent excel = (await readTableFile(
      xlsx,
      decode: (List<int> b) async => decodeXlsx(b),
    ))!;
    expect(excel.book, isNotNull);
    expect(excel.table.rows.single, <String>['05.03.2026', '1']);
    final TableFileContent csv = (await readTableFile(
      utf8.encode('Дата;Сумма\r\n05.03.2026;1\r\n'),
    ))!;
    expect(csv.book, isNull);
    expect(csv.table.headers, <String>['Дата', 'Сумма']);
  });
}
