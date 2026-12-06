import 'dart:io';
import 'dart:typed_data';

import 'package:aqsha/core/xlsx/xlsx_book.dart';
import 'package:aqsha/core/xlsx/xlsx_reader.dart';
import 'package:aqsha/core/xlsx/xlsx_writer.dart';
import 'package:flutter_test/flutter_test.dart';

/// 20 000 операций в 11 колонках — как выгрузка за несколько лет.
XlsxBook bigBook(int rows) => XlsxBook(<XlsxSheet>[
  XlsxSheet(
    name: 'Операции',
    header: true,
    rows: <List<XlsxCell?>>[
      <XlsxCell?>[for (int c = 0; c < 11; c++) XlsxText('Колонка $c')],
      for (int i = 0; i < rows; i++)
        <XlsxCell?>[
          XlsxDate(DateTime(2026, 3, 5).add(Duration(hours: i))),
          XlsxTime(i % 24, i % 60),
          XlsxText(i.isEven ? 'Расход' : 'Доход'),
          XlsxNumber(-2500.5 - i, money: true),
          const XlsxText('KZT'),
          const XlsxText('Kaspi Gold'),
          null,
          XlsxText(i.isEven ? 'Азық-түлік' : 'Жалақы'),
          XlsxText('Заметка №$i'),
          XlsxText('Magnum №${i % 50}'),
          const XlsxText('Вручную'),
        ],
    ],
  ),
]);

void main() {
  test('20 000 строк пишутся и читаются быстрее порога', () {
    final XlsxBook book = bigBook(20000);
    final Stopwatch sw = Stopwatch()..start();
    final Uint8List bytes = encodeXlsx(book);
    final int write = sw.elapsedMilliseconds;
    final XlsxBook back = decodeXlsx(bytes);
    final int read = sw.elapsedMilliseconds - write;
    stdout.writeln(
      'xlsx 20 000 строк: запись $write мс, чтение $read мс, '
      '${bytes.length ~/ 1024} КБ',
    );
    expect(back.sheets.single.rows, hasLength(20001));
    expect(write, lessThan(_writeLimitMs));
    expect(read, lessThan(_readLimitMs));
  });
}

// Пороги — ×5 от замера на Mac (flutter test, JIT: 250 и 620 мс): сторож от
// случайного квадратичного кода, а не точный замер.
const int _writeLimitMs = 1500;
const int _readLimitMs = 3500;
