import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/data_transfer/domain/csv_export.dart';
import 'package:aqsha/features/data_transfer/domain/table_export_period.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:flutter_test/flutter_test.dart';

import 'table_test_labels.dart';

void main() {
  group('buildTransactionsCsv', () {
    test('заголовки, дата и время, знак расхода, запятая, перевод, CRLF', () {
      final String csv = buildTransactionsCsv(<TransactionListItem>[
        TransactionListItem(
          id: 2,
          amountMinor: 1000000,
          type: EntryType.transfer,
          date: DateTime(2026, 12, 4, 9, 30),
          accountName: 'Kaspi Gold',
          transferAccountName: 'Депозит',
        ),
        TransactionListItem(
          id: 1,
          amountMinor: 250050,
          type: EntryType.expense,
          date: DateTime(2026, 12, 3, 14, 5),
          accountName: 'Kaspi Gold',
          note: 'кофе; "с собой"',
          merchant: 'Coffee Boom',
          categoryNameRu: 'Кафе',
          categoryNameKk: 'Кафе (kk)',
          source: TransactionSource.walletPay,
        ),
        TransactionListItem(
          id: 3,
          amountMinor: 45000000,
          type: EntryType.income,
          date: DateTime(2026, 11, 25),
          accountName: 'Kaspi Gold',
          categoryNameRu: 'Зарплата',
        ),
      ], tableLabelsRu);
      expect(
        csv,
        'Дата;Время;Тип;Сумма;Валюта;Счёт;Счёт получателя;Категория;'
        'Заметка;Место;Источник\r\n'
        '25.11.2026;00:00;Доход;450000,00;KZT;Kaspi Gold;;Зарплата;;;Вручную\r\n'
        '03.12.2026;14:05;Расход;-2500,50;KZT;Kaspi Gold;;Кафе;'
        '"кофе; ""с собой""";Coffee Boom;Apple Pay\r\n'
        '04.12.2026;09:30;Перевод;10000,00;KZT;Kaspi Gold;Депозит;;;;Вручную\r\n',
      );
    });

    test('текст, похожий на формулу, — с апострофом; сумма — нет', () {
      final String csv = buildTransactionsCsv(<TransactionListItem>[
        TransactionListItem(
          id: 1,
          amountMinor: 70000,
          type: EntryType.expense,
          date: DateTime(2026, 12, 1, 8),
          accountName: '@Наличные',
          note: '=1+1',
          merchant: '+77011234567',
        ),
      ], tableLabelsRu);
      expect(
        csv.split('\r\n')[1],
        "01.12.2026;08:00;Расход;-700,00;KZT;'@Наличные;;;'=1+1;'+77011234567;"
        'Вручную',
      );
    });

    test('категории — на языке интерфейса', () {
      final String csv = buildTransactionsCsv(<TransactionListItem>[
        TransactionListItem(
          id: 1,
          amountMinor: 100,
          type: EntryType.expense,
          date: DateTime(2026, 12, 3),
          accountName: 'Қолма-қол',
          categoryNameRu: 'Кафе',
          categoryNameKk: 'Кафелер',
        ),
      ], tableLabelsKk);
      expect(csv, contains(';Кафелер;'));
      expect(csv, startsWith('Күні;'));
    });
  });

  group('tableExportRange', () {
    final DateTime today = DateTime(2026, 12, 4, 15);

    test('этот и прошлый год, всё время', () {
      final TableExportRange year = tableExportRange(
        TableExportPeriod.thisYear,
        today: today,
      );
      expect(year.start, DateTime(2026));
      expect(year.end, DateTime(2027));
      expect(year.baseName, 'aqsha_2026');

      final TableExportRange last = tableExportRange(
        TableExportPeriod.lastYear,
        today: today,
      );
      expect(last.start, DateTime(2025));
      expect(last.end, DateTime(2026));
      expect(last.baseName, 'aqsha_2025');

      final TableExportRange all = tableExportRange(
        TableExportPeriod.allTime,
        today: today,
      );
      expect(all.start.isBefore(DateTime(2000)), isTrue);
      expect(all.end.isAfter(DateTime(2100)), isTrue);
      expect(all.baseName, 'aqsha_all');
    });

    test('свой период — по последний день включительно', () {
      final TableExportRange r = tableExportRange(
        TableExportPeriod.custom,
        today: today,
        customStart: DateTime(2026, 3),
        customEnd: DateTime(2026, 3, 31),
      );
      expect(r.start, DateTime(2026, 3));
      expect(r.end, DateTime(2026, 4));
      expect(r.baseName, 'aqsha_2026-03-01_2026-03-31');
    });
  });
}
