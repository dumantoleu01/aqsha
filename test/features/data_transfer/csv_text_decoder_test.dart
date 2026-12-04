import 'dart:convert';

import 'package:aqsha/features/data_transfer/domain/csv_text_decoder.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('UTF-8 с BOM: BOM убирается', () {
    final DecodedCsvText d = decodeCsvBytes(<int>[
      0xEF,
      0xBB,
      0xBF,
      ...utf8.encode('Күні;Сомасы'),
    ]);
    expect(d.text, 'Күні;Сомасы');
    expect(d.encoding, CsvTextEncoding.utf8);
  });

  test('UTF-8 без BOM', () {
    final DecodedCsvText d = decodeCsvBytes(utf8.encode('Дата;Сумма\n₸'));
    expect(d.text, 'Дата;Сумма\n₸');
    expect(d.encoding, CsvTextEncoding.utf8);
  });

  test('не UTF-8 — читаем как Windows-1251 (Excel на Windows)', () {
    // «Дата;Ёлка №1 — 500» в Windows-1251.
    final DecodedCsvText d = decodeCsvBytes(<int>[
      0xC4, 0xE0, 0xF2, 0xE0, 0x3B, // Дата;
      0xA8, 0xEB, 0xEA, 0xE0, 0x20, // Ёлка
      0xB9, 0x31, 0x20, 0x97, 0x20, // №1 —
      0x35, 0x30, 0x30, // 500
    ]);
    expect(d.text, 'Дата;Ёлка №1 — 500');
    expect(d.encoding, CsvTextEncoding.windows1251);
  });

  test('UTF-16 LE с BOM («Текст Юникод» из Excel)', () {
    final List<int> bytes = <int>[0xFF, 0xFE];
    for (final int unit in 'Сумма\t₸'.codeUnits) {
      bytes
        ..add(unit & 0xFF)
        ..add(unit >> 8);
    }
    final DecodedCsvText d = decodeCsvBytes(bytes);
    expect(d.text, 'Сумма\t₸');
    expect(d.encoding, CsvTextEncoding.utf16);
  });

  test('csvBytesWithBom: UTF-8 с BOM для Excel', () {
    expect(csvBytesWithBom('Ә'), <int>[0xEF, 0xBB, 0xBF, 0xD3, 0x98]);
  });
}
