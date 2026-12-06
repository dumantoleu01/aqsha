import 'dart:io';
import 'dart:typed_data';

import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/xlsx/xlsx_book.dart';
import 'package:aqsha/core/xlsx/xlsx_reader.dart';
import 'package:aqsha/core/xlsx/xlsx_writer.dart';
import 'package:aqsha/features/data_transfer/domain/table_columns.dart';
import 'package:aqsha/features/data_transfer/domain/table_file_gateway.dart';
import 'package:aqsha/features/data_transfer/presentation/cubit/table_import_cubit.dart';
import 'package:aqsha/features/data_transfer/presentation/cubit/table_import_state.dart';
import 'package:aqsha/features/data_transfer/presentation/table_labels.dart';
import 'package:aqsha/features/data_transfer/presentation/workbook_label_texts.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_table_file_gateway.dart';
import 'table_test_env.dart';

/// Лист «Операции» как в своей выгрузке: шапка ru и две строки.
Uint8List operationsBook() => encodeXlsx(
  XlsxBook(<XlsxSheet>[
    XlsxSheet(
      name: 'Операции',
      header: true,
      rows: <List<XlsxCell?>>[
        <XlsxCell?>[
          for (final String h in workbookLabelsFor('ru').operations.headerRow)
            XlsxText(h),
        ],
        <XlsxCell?>[
          XlsxDate(DateTime(2026, 3, 5)),
          const XlsxTime(14, 7),
          const XlsxText('Расход'),
          const XlsxNumber(-2500.5, money: true),
          const XlsxText('KZT'),
          const XlsxText('Наличные'),
          null,
          const XlsxText('Продукты'),
          const XlsxText('=1+1'),
          const XlsxText('Magnum'),
          const XlsxText('Вручную'),
        ],
        <XlsxCell?>[
          XlsxDate(DateTime(2026, 3, 6)),
          const XlsxTime(9, 30),
          const XlsxText('Доход'),
          const XlsxNumber(150000, money: true),
          const XlsxText('KZT'),
          const XlsxText('Kaspi Gold'),
          null,
          const XlsxText('Зарплата'),
        ],
      ],
    ),
  ]),
);

void main() {
  late TableTestEnv env;
  late FakeTableFileGateway files;

  setUp(() async {
    env = await TableTestEnv.create();
    files = FakeTableFileGateway(
      picked: PickedTableFile(name: 'aqsha_2026.xlsx', bytes: operationsBook()),
    );
  });
  tearDown(() => env.db.close());

  TableImportCubit cubit() => TableImportCubit(
    files,
    env.accounts,
    env.preview,
    env.import,
    aqshaHeaders: aqshaHeaderSets(),
    decode: (List<int> b) async => decodeXlsx(b),
  );

  Future<TableImportMapping> mapping(TableImportCubit c) async =>
      await c.stream.firstWhere(
            (TableImportState s) =>
                s is TableImportMapping && s.preview != null,
          )
          as TableImportMapping;

  test('свой .xlsx: узнан, поля свои, суммы и типы — из чисел', () async {
    final TableImportCubit c = cubit()..pick();
    final TableImportMapping s = await mapping(c);
    expect(s.preset, TablePreset.aqsha);
    expect(s.table.encoding, isNull);
    expect(s.preview!.toImport.map((e) => e.draft.amountMinor), <int>[
      250050,
      15000000,
    ]);
    expect(s.preview!.toImport.map((e) => e.accountId), <int>[
      env.cash,
      env.gold,
    ]);

    await c.importAll();
    expect(c.state, const TableImportState.done(2));
    final List<TransactionListItem> saved = await env.year2026();
    final TransactionListItem first = saved.firstWhere(
      (TransactionListItem t) => t.type == EntryType.expense,
    );
    expect(first.date, DateTime(2026, 3, 5, 14, 7));
    expect(first.note, '=1+1');
    expect(first.categoryNameRu, 'Продукты');
    await c.close();
  });

  test('тот же файл второй раз — ноль новых', () async {
    final TableImportCubit c = cubit()..pick();
    await mapping(c);
    await c.importAll();
    await c.close();

    final TableImportCubit again = cubit()..pick();
    final TableImportMapping s = await mapping(again);
    expect(s.preview!.toImport, isEmpty);
    await again.close();
  });

  test('книга после LibreOffice: лист «Операции» среди шести', () async {
    files.picked = PickedTableFile(
      name: 'aqsha_all.xlsx',
      bytes: File(
        'test/fixtures/xlsx/aqsha_all_libreoffice.xlsx',
      ).readAsBytesSync(),
    );
    final TableImportCubit c = cubit()..pick();
    final TableImportMapping s = await mapping(c);
    expect(s.preset, TablePreset.aqsha);
    expect(s.table.rows, hasLength(2));
    await c.close();
  });

  test('старый .xls, пароль, не таблица — понятная причина', () async {
    Future<TableImportProblem?> problemFor(List<int> bytes) async {
      files.picked = PickedTableFile(
        name: 'x.xls',
        bytes: Uint8List.fromList(bytes),
      );
      final TableImportCubit c = cubit();
      await c.pick();
      final TableImportState s = c.state;
      await c.close();
      return s is TableImportChoose ? s.problem : null;
    }

    const List<int> ole = <int>[0xD0, 0xCF, 0x11, 0xE0, 0xA1, 0xB1, 0x1A, 0xE1];
    expect(
      await problemFor(<int>[...ole, ...List<int>.filled(64, 0)]),
      TableImportProblem.legacyXls,
    );
    expect(
      await problemFor(<int>[
        ...ole,
        for (final int ch in 'EncryptedPackage'.codeUnits) ...<int>[ch, 0],
      ]),
      TableImportProblem.encrypted,
    );
    expect(
      await problemFor(<int>[0x50, 0x4B, 3, 4, 0, 0]),
      TableImportProblem.unreadable,
    );
  });
}
