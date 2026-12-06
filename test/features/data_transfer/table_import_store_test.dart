import 'dart:io';

import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/data_transfer/data/drift_table_import_store.dart';
import 'package:aqsha/features/data_transfer/domain/table_entry_draft.dart';
import 'package:aqsha/features/data_transfer/domain/table_import_plan.dart';
import 'package:aqsha/features/data_transfer/domain/table_import_store.dart';
import 'package:flutter_test/flutter_test.dart';

import 'table_test_env.dart';

TableImportEntry entry(int i, {required int accountId, int? categoryId}) =>
    TableImportEntry(
      draft: TableEntryDraft(
        date: DateTime(2026, 1, 1).add(Duration(minutes: i)),
        amountMinor: 1000 + i,
        type: EntryType.expense,
        note: 'строка $i',
      ),
      accountId: accountId,
      categoryId: categoryId,
    );

void main() {
  late TableTestEnv env;

  setUp(() async => env = await TableTestEnv.create());
  tearDown(() => env.db.close());

  test('новые счёт и категория по временным номерам, операции к ним', () async {
    final int count = await DriftTableImportStore(env.db).save(
      TableImportBatch(
        accounts: const <PlannedAccount>[
          PlannedAccount(
            tempId: -1,
            name: 'Halyk',
            type: AccountType.card,
            initialBalanceMinor: 500000,
          ),
        ],
        categories: const <PlannedCategory>[
          PlannedCategory(
            tempId: -1,
            nameKk: 'Гүлдер',
            nameRu: 'Цветы',
            type: EntryType.expense,
            colorValue: 0xFFE91E63,
            archived: true,
          ),
        ],
        entries: <TableImportEntry>[
          entry(0, accountId: -1, categoryId: -1),
          entry(1, accountId: env.gold),
        ],
      ),
    );
    expect(count, 2);
    final AccountRow halyk = (await env.db.select(env.db.accounts).get())
        .singleWhere((AccountRow a) => a.name == 'Halyk');
    expect(halyk.initialBalanceMinor, 500000);
    final CategoryRow flowers = (await env.db.select(env.db.categories).get())
        .singleWhere((CategoryRow c) => c.nameRu == 'Цветы');
    expect(flowers.isArchived, isTrue);
    final List<TransactionRow> rows = await env.db
        .select(env.db.transactions)
        .get();
    expect(rows.map((TransactionRow t) => t.accountId), <int>[
      halyk.id,
      env.gold,
    ]);
    expect(rows.first.categoryId, flowers.id);
    expect(rows.first.source, TransactionSource.import);
    expect(rows.first.importHash, startsWith('csv|'));
  });

  test('ошибка посреди записи — не записано ничего', () async {
    final Future<int> broken = DriftTableImportStore(env.db).save(
      TableImportBatch(
        accounts: const <PlannedAccount>[
          PlannedAccount(tempId: -1, name: 'Halyk', type: AccountType.card),
        ],
        entries: <TableImportEntry>[
          entry(0, accountId: -1),
          entry(1, accountId: 999999), // такого счёта нет — FOREIGN KEY
        ],
      ),
    );
    await expectLater(broken, throwsA(anything));
    expect(
      (await env.db.select(env.db.accounts).get()).map(
        (AccountRow a) => a.name,
      ),
      isNot(contains('Halyk')),
    );
    expect(await env.db.select(env.db.transactions).get(), isEmpty);
  });

  test('20 000 операций пишутся одной пачкой быстрее порога', () async {
    final Stopwatch sw = Stopwatch()..start();
    await DriftTableImportStore(env.db).save(
      TableImportBatch(
        entries: <TableImportEntry>[
          for (int i = 0; i < 20000; i++) entry(i, accountId: env.gold),
        ],
      ),
    );
    stdout.writeln('запись 20 000 операций: ${sw.elapsedMilliseconds} мс');
    expect(await env.db.select(env.db.transactions).get(), hasLength(20000));
    // Порог ×5 от замера на Mac (SQLite в памяти).
    expect(sw.elapsedMilliseconds, lessThan(_limitMs));
  });
}

const int _limitMs = 10000;
