import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/data_transfer/domain/csv_cell_parsers.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CsvDateReader', () {
    const CsvDateReader reader = CsvDateReader();

    test('дд.мм.гггг, гггг-мм-дд, дд/мм/гггг — с временем и без', () {
      expect(reader.read('03.12.2026'), DateTime(2026, 12, 3));
      expect(reader.read('3.12.26'), DateTime(2026, 12, 3));
      expect(reader.read('2026-12-03'), DateTime(2026, 12, 3));
      expect(reader.read('2026-12-03T14:05:30'), DateTime(2026, 12, 3, 14, 5));
      expect(reader.read('03/12/2026 9:41'), DateTime(2026, 12, 3, 9, 41));
      expect(
        reader.read('03.12.2026', time: '14:05'),
        DateTime(2026, 12, 3, 14, 5),
      );
    });

    test('не дата или несуществующий день — null', () {
      expect(reader.read(''), isNull);
      expect(reader.read('вчера'), isNull);
      expect(reader.read('31.02.2026'), isNull);
      expect(reader.read('2026-13-01'), isNull);
    });

    test('мм/дд/гггг — только если колонка однозначна', () {
      final CsvDateReader us = CsvDateReader.forSamples(<String>[
        '12/03/2026',
        '12/25/2026',
      ]);
      expect(us.read('12/03/2026'), DateTime(2026, 12, 3));

      final CsvDateReader eu = CsvDateReader.forSamples(<String>[
        '12/03/2026',
        '25/12/2026',
      ]);
      expect(eu.read('12/03/2026'), DateTime(2026, 3, 12));

      // Неоднозначно (оба числа ≤ 12) — день первым, как в Казахстане.
      final CsvDateReader unclear = CsvDateReader.forSamples(<String>[
        '01/02/2026',
      ]);
      expect(unclear.read('01/02/2026'), DateTime(2026, 2, 1));
    });
  });

  group('parseCsvAmountMinor', () {
    test('пробелы, запятая, точка, минусы, знак валюты', () {
      expect(parseCsvAmountMinor('1 234,56'), 123456);
      expect(parseCsvAmountMinor('1234.56'), 123456);
      expect(parseCsvAmountMinor('-2 500'), -250000);
      expect(parseCsvAmountMinor('\u22122 500'), -250000);
      expect(parseCsvAmountMinor('2\u00A0500,00 ₸'), 250000);
      expect(parseCsvAmountMinor('-2500,00'), -250000);
      expect(parseCsvAmountMinor('+300'), 30000);
      expect(parseCsvAmountMinor('KZT 1 000'), 100000);
      expect(parseCsvAmountMinor('12,5'), 1250);
    });

    test('разделители тысяч: 1,234.56 · 1.234,56 · 2.500 · (1 500)', () {
      expect(parseCsvAmountMinor('1,234.56'), 123456);
      expect(parseCsvAmountMinor('1.234,56'), 123456);
      expect(parseCsvAmountMinor('2.500'), 250000);
      expect(parseCsvAmountMinor('1,234,567'), 123456700);
      expect(parseCsvAmountMinor('(1 500)'), -150000);
    });

    test('не число — null', () {
      expect(parseCsvAmountMinor(''), isNull);
      expect(parseCsvAmountMinor('кофе'), isNull);
      expect(parseCsvAmountMinor('-'), isNull);
    });
  });

  group('parseCsvEntryType', () {
    test('ru, kk, en', () {
      for (final String s in <String>['Расход', 'шығыс', 'Expense']) {
        expect(parseCsvEntryType(s), EntryType.expense, reason: s);
      }
      for (final String s in <String>['Доход', 'Кіріс', 'income']) {
        expect(parseCsvEntryType(s), EntryType.income, reason: s);
      }
      for (final String s in <String>['Перевод', 'Аударым', 'Transfer']) {
        expect(parseCsvEntryType(s), EntryType.transfer, reason: s);
      }
    });

    test('пусто или непонятно — null', () {
      expect(parseCsvEntryType(''), isNull);
      expect(parseCsvEntryType('что-то'), isNull);
    });
  });
}
