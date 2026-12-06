import 'dart:convert';

import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/data_transfer/domain/table_columns.dart';
import 'package:aqsha/features/data_transfer/domain/csv_export.dart';
import 'package:aqsha/features/data_transfer/domain/table_import_preview.dart';
import 'package:aqsha/features/data_transfer/domain/table_rows.dart';
import 'package:aqsha/features/data_transfer/domain/csv_table.dart';
import 'package:aqsha/features/data_transfer/domain/import_table.dart';
import 'package:aqsha/features/data_transfer/domain/csv_text_decoder.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';

import 'table_test_env.dart';
import 'table_test_labels.dart';

void main() {
  // Две базы в памяти одновременно (откуда и куда) — это нарочно.
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late TableTestEnv source;

  setUp(() async {
    source = await TableTestEnv.create();
    final int cafe = await source.category('Кафе и рестораны');
    final int salary = await source.category('Зарплата');
    await source.transactions.createTransaction(
      accountId: source.gold,
      categoryId: cafe,
      amountMinor: 250050,
      type: EntryType.expense,
      date: DateTime(2026, 12, 3, 14, 5, 42),
      note: 'кофе; "с собой"',
      merchant: 'Coffee Boom',
    );
    await source.transactions.createTransaction(
      accountId: source.gold,
      categoryId: cafe,
      amountMinor: 250050,
      type: EntryType.expense,
      date: DateTime(2026, 12, 3, 14, 5),
      note: 'кофе; "с собой"',
      merchant: 'Coffee Boom',
    );
    await source.transactions.createTransaction(
      accountId: source.cash,
      categoryId: salary,
      amountMinor: 45000000,
      type: EntryType.income,
      date: DateTime(2026, 11, 25, 9),
    );
    await source.transactions.createTransaction(
      accountId: source.gold,
      amountMinor: 1000000,
      type: EntryType.transfer,
      date: DateTime(2026, 12, 4, 9, 30),
      transferAccountId: source.deposit,
      note: 'в копилку\nна отпуск',
    );
    await source.transactions.createTransaction(
      accountId: source.cash,
      amountMinor: 70000,
      type: EntryType.expense,
      date: DateTime(2026, 12, 1, 8),
      // Похоже на формулу: в CSV уходит с апострофом, обратно — без.
      note: '=1+1',
      merchant: '-скидка',
    );
  });
  tearDown(() => source.db.close());

  Future<List<int>> exportBytes() async => csvBytesWithBom(
    buildTransactionsCsv(await source.year2026(), tableLabelsRu),
  );

  /// Импорт [bytes] в [env]: сколько записано и что пропущено.
  Future<(int, Map<TableSkipReason, int>)> importInto(
    TableTestEnv env,
    List<int> bytes,
  ) async {
    final ImportTable table = readCsvTable(bytes)!;
    final TableColumnGuess guess = guessTableColumns(
      table.headers,
      aqshaHeaders: <List<String>>[tableLabelsRu.headerRow],
    );
    expect(guess.preset, TablePreset.aqsha);
    final TableImportPreview preview = await env.preview(
      table: table,
      fields: guess.fields,
      defaultAccountId: env.cash,
    );
    return (await env.import(preview), preview.skipped);
  }

  /// Запись без id и источника — для сравнения баз.
  List<String> view(List<TransactionListItem> items) => <String>[
    for (final TransactionListItem t in items)
      <Object?>[
        t.date,
        t.amountMinor,
        t.type,
        t.accountName,
        t.transferAccountName,
        t.categoryNameRu,
        t.note,
        t.merchant,
      ].join('|'),
  ]..sort();

  test('экспорт → импорт в чистую базу даёт те же записи', () async {
    final TableTestEnv target = await TableTestEnv.create();
    addTearDown(target.db.close);
    final (int count, Map<TableSkipReason, int> skipped) = await importInto(
      target,
      await exportBytes(),
    );
    expect(count, 5);
    expect(skipped, isEmpty);

    final List<TransactionListItem> before = await source.year2026();
    final List<TransactionListItem> after = await target.year2026();
    // В CSV время — до минуты.
    expect(
      view(after),
      view(<TransactionListItem>[
        for (final TransactionListItem t in before)
          t.copyWith(
            date: DateTime(
              t.date.year,
              t.date.month,
              t.date.day,
              t.date.hour,
              t.date.minute,
            ),
          ),
      ]),
    );
    expect(
      after.every(
        (TransactionListItem t) => t.source == TransactionSource.import,
      ),
      isTrue,
    );
  });

  test('повторный импорт того же файла не создаёт дублей', () async {
    final TableTestEnv target = await TableTestEnv.create();
    addTearDown(target.db.close);
    final List<int> bytes = await exportBytes();
    await importInto(target, bytes);

    final (int count, Map<TableSkipReason, int> skipped) = await importInto(
      target,
      bytes,
    );
    expect(count, 0);
    expect(skipped, <TableSkipReason, int>{TableSkipReason.duplicate: 5});
    expect(await target.year2026(), hasLength(5));
  });

  test('свой файл в ту же базу — все строки уже есть', () async {
    final (int count, Map<TableSkipReason, int> skipped) = await importInto(
      source,
      await exportBytes(),
    );
    expect(count, 0);
    expect(skipped, <TableSkipReason, int>{TableSkipReason.duplicate: 5});
  });

  test('ненайденная категория создаётся и попадает в предпросмотр', () async {
    const String csv =
        'date,account,category,amount,currency,converted amount,currency,description\n'
        '03/12/2026,Наличные,Цветы,-5000,KZT,-5000,KZT,цветы\n'
        '04/12/2026,Наличные,кафе и рестораны,-1500,KZT,-1500,KZT,\n'
        ',Наличные,Цветы,-100,KZT,-100,KZT,без даты\n';
    final ImportTable table = readCsvTable(utf8.encode(csv))!;
    final TableImportPreview preview = await source.preview(
      table: table,
      fields: guessTableColumns(table.headers).fields,
      defaultAccountId: source.gold,
    );
    expect(preview.toImport, hasLength(2));
    expect(preview.newCategoryNames, <String>['Цветы']);
    expect(preview.skipped, <TableSkipReason, int>{TableSkipReason.noDate: 1});

    expect(await source.import(preview), 2);
    final List<TransactionListItem> gifts = (await source.year2026())
        .where((TransactionListItem t) => t.categoryNameRu == 'Цветы')
        .toList();
    expect(gifts.single.amountMinor, 500000);
    expect(gifts.single.accountName, 'Наличные');
  });
}
