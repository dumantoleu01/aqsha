import 'dart:convert';

import 'package:aqsha/features/data_transfer/domain/csv_table.dart';
import 'package:aqsha/features/data_transfer/domain/import_table.dart';
import 'package:aqsha/features/data_transfer/domain/csv_text_decoder.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('кодировка, разделитель и заголовки после строк-«шапки»', () {
    final ImportTable table = readCsvTable(
      csvBytesWithBom(
        'Выписка по карте\r\n'
        'Период: декабрь\r\n'
        'Дата;Сумма;Описание\r\n'
        '03.12.2026;-2 500;кофе\r\n'
        '04.12.2026;-700;"автобус; 2 поездки"\r\n',
      ),
    )!;
    expect(table.delimiter, ';');
    expect(table.encoding, CsvTextEncoding.utf8);
    expect(table.headers, <String>['Дата', 'Сумма', 'Описание']);
    expect(table.rows, <List<String>>[
      <String>['03.12.2026', '-2 500', 'кофе'],
      <String>['04.12.2026', '-700', 'автобус; 2 поездки'],
    ]);
  });

  test('пример значения колонки — первое непустое', () {
    final ImportTable table = readCsvTable(
      utf8.encode('date,note\n03/12/2026,\n04/12/2026,кофе\n'),
    )!;
    expect(table.sample(0), '03/12/2026');
    expect(table.sample(1), 'кофе');
  });

  test('пустой файл — null', () {
    expect(readCsvTable(utf8.encode('\n\n')), isNull);
  });
}
