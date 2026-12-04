import 'package:aqsha/features/data_transfer/domain/csv_codec.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('parseCsv', () {
    test('простые строки через точку с запятой, CRLF', () {
      expect(parseCsv('a;b;c\r\n1;2;3\r\n', delimiter: ';'), <List<String>>[
        <String>['a', 'b', 'c'],
        <String>['1', '2', '3'],
      ]);
    });

    test('кавычки, "" внутри и перенос строки внутри кавычек', () {
      const String text =
          'Заметка,Сумма\n"кофе, ""Арабика""",100\n"две\nстроки",200';
      expect(parseCsv(text, delimiter: ','), <List<String>>[
        <String>['Заметка', 'Сумма'],
        <String>['кофе, "Арабика"', '100'],
        <String>['две\nстроки', '200'],
      ]);
    });

    test('BOM в начале убирается, пустые строки пропускаются', () {
      expect(
        parseCsv('\uFEFFa\tb\n\n1\t2\n\n', delimiter: '\t'),
        <List<String>>[
          <String>['a', 'b'],
          <String>['1', '2'],
        ],
      );
    });

    test('пустые ячейки и пустая последняя ячейка сохраняются', () {
      expect(parseCsv('a;;c;\r1;2;;', delimiter: ';'), <List<String>>[
        <String>['a', '', 'c', ''],
        <String>['1', '2', '', ''],
      ]);
    });
  });

  group('detectCsvDelimiter', () {
    test('по первой строке: ; , или табуляция', () {
      expect(detectCsvDelimiter('Дата;Сумма;Заметка\n1;2;3'), ';');
      expect(detectCsvDelimiter('date,account,category,amount'), ',');
      expect(detectCsvDelimiter('date\tamount\tnote'), '\t');
    });

    test('разделитель внутри кавычек не считается', () {
      expect(detectCsvDelimiter('"a;b;c",d,e\n1,2,3'), ',');
    });
  });

  group('encodeCsv', () {
    test('CRLF, экранирование кавычек, разделителя и переносов', () {
      expect(
        encodeCsv(<List<String>>[
          <String>['Дата', 'Заметка'],
          <String>['03.12.2026', 'кофе; "с собой"'],
          <String>['04.12.2026', 'две\nстроки'],
        ]),
        'Дата;Заметка\r\n'
        '03.12.2026;"кофе; ""с собой"""\r\n'
        '04.12.2026;"две\nстроки"\r\n',
      );
    });

    test('закодированное разбирается обратно в то же самое', () {
      final List<List<String>> rows = <List<String>>[
        <String>['a', 'b;c', '"q"'],
        <String>['', 'x\r\ny', ' пробел '],
      ];
      expect(parseCsv(encodeCsv(rows), delimiter: ';'), rows);
    });
  });
}
