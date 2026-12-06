import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/data_transfer/domain/table_columns.dart';
import 'package:aqsha/features/data_transfer/domain/table_entry_draft.dart';
import 'package:aqsha/features/data_transfer/domain/table_rows.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const List<TableField> monefy = <TableField>[
    TableField.date,
    TableField.account,
    TableField.category,
    TableField.amount,
    TableField.skip,
    TableField.note,
  ];

  test('тип — по знаку суммы, если колонки «Тип» нет', () {
    final TableRowsReading r = readTableRows(const <List<String>>[
      <String>['03/12/2026', 'Cash', 'Кафе', '-2500', 'KZT', 'кофе с Асель'],
      <String>['25/11/2026', 'Card', 'Зарплата', '450000', 'KZT', ''],
    ], monefy);
    expect(r.drafts, <TableEntryDraft>[
      TableEntryDraft(
        date: DateTime(2026, 12, 3),
        amountMinor: 250000,
        type: EntryType.expense,
        account: 'Cash',
        category: 'Кафе',
        note: 'кофе с Асель',
      ),
      TableEntryDraft(
        date: DateTime(2026, 11, 25),
        amountMinor: 45000000,
        type: EntryType.income,
        account: 'Card',
        category: 'Зарплата',
      ),
    ]);
    expect(r.skipped, isEmpty);
  });

  test('колонка «Тип» важнее знака; время — из своей колонки', () {
    final TableRowsReading r = readTableRows(
      const <List<String>>[
        <String>['03.12.2026', '14:05', 'Расход', '2 500,00', 'Kaspi', 'Kaspi'],
        <String>[
          '04.12.2026',
          '09:00',
          'Перевод',
          '10 000',
          'Kaspi',
          'Депозит',
        ],
      ],
      const <TableField>[
        TableField.date,
        TableField.time,
        TableField.type,
        TableField.amount,
        TableField.account,
        TableField.transferAccount,
      ],
    );
    expect(r.drafts.first.type, EntryType.expense);
    expect(r.drafts.first.date, DateTime(2026, 12, 3, 14, 5));
    expect(r.drafts.first.amountMinor, 250000);
    expect(r.drafts.last.type, EntryType.transfer);
    expect(r.drafts.last.transferAccount, 'Депозит');
  });

  test('строки без даты или суммы пропускаются с причиной', () {
    final TableRowsReading r = readTableRows(const <List<String>>[
      <String>['', 'Cash', 'Кафе', '-100', 'KZT', ''],
      <String>['вчера', 'Cash', 'Кафе', '-100', 'KZT', ''],
      <String>['03/12/2026', 'Cash', 'Кафе', '', 'KZT', ''],
      <String>['03/12/2026', 'Cash', 'Кафе', '0', 'KZT', ''],
      <String>['03/12/2026'],
    ], monefy);
    expect(r.drafts, isEmpty);
    expect(r.skipped, <TableSkipReason, int>{
      TableSkipReason.noDate: 2,
      TableSkipReason.noAmount: 3,
    });
  });

  test('importHash: та же строка — тот же хэш, другая заметка — другой', () {
    final TableEntryDraft a = TableEntryDraft(
      date: DateTime(2026, 12, 3, 14, 5),
      amountMinor: 250000,
      type: EntryType.expense,
      note: ' Кофе ',
    );
    expect(a.importHash, a.copyWith(note: 'кофе').importHash);
    expect(a.importHash, isNot(a.copyWith(note: 'чай').importHash));
    expect(a.importHash, startsWith('csv|'));
  });
}
