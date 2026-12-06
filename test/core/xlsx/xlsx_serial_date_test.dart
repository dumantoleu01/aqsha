import 'package:aqsha/core/xlsx/xlsx_serial_date.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('дата ↔ серийное число Excel', () {
    expect(xlsxSerial(DateTime(2026, 3, 5)), 46086);
    expect(xlsxSerial(DateTime(1900, 3, 1)), 61);
    expect(xlsxSerial(DateTime(2026, 3, 5, 12)), 46086.5);
    expect(xlsxSerialToDate(46086), DateTime(2026, 3, 5));
    expect(xlsxSerialToDate(46086.588194444445), DateTime(2026, 3, 5, 14, 7));
    expect(xlsxSerialToDate(0, date1904: true), DateTime(1904));
  });

  test('время дня — доля суток', () {
    expect(xlsxTimeSerial(12, 0, 0), 0.5);
    expect(xlsxTimeSerial(6, 0, 0), 0.25);
  });

  test('буквы колонок', () {
    expect(xlsxColumnName(0), 'A');
    expect(xlsxColumnName(25), 'Z');
    expect(xlsxColumnName(26), 'AA');
    expect(xlsxColumnName(27), 'AB');
    expect(xlsxColumnName(16383), 'XFD');
    expect(xlsxColumnIndex('A1'), 0);
    expect(xlsxColumnIndex('ab12'), 27);
    expect(xlsxColumnIndex('XFD1048576'), 16383);
    expect(xlsxColumnIndex('12'), isNull);
  });

  test('формат ячейки — дата или нет', () {
    expect(isXlsxDateFormat(14, null), isTrue);
    expect(isXlsxDateFormat(20, null), isTrue);
    expect(isXlsxDateFormat(4, null), isFalse);
    expect(isXlsxDateFormat(0, null), isFalse);
    expect(isXlsxDateFormat(164, 'dd.mm.yyyy'), isTrue);
    expect(isXlsxDateFormat(165, '[h]:mm'), isTrue);
    expect(isXlsxDateFormat(166, '[\$-419]DD MMMM YYYY'), isTrue);
    expect(isXlsxDateFormat(167, '#,##0.00\\ "₸"'), isFalse);
    expect(isXlsxDateFormat(168, '[Red]#,##0.00'), isFalse);
    expect(isXlsxDateFormat(169, '0.00 "days"'), isFalse);
    expect(isXlsxDateFormat(170, 'General'), isFalse);
  });
}
