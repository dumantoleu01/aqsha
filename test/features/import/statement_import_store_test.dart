import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/import/domain/parsed_entry.dart';
import 'package:aqsha/features/import/domain/statement_import_store.dart';
import 'package:aqsha/core/database/app_database.dart';
import 'package:flutter_test/flutter_test.dart';

import 'statement_test_env.dart';

void main() {
  late StatementTestEnv env;

  setUp(() async => env = await StatementTestEnv.create());
  tearDown(() => env.db.close());

  ParsedEntry entry(String description, int amountMinor) => ParsedEntry(
    date: DateTime(2026, 12, 8),
    amountMinor: amountMinor,
    type: EntryType.expense,
    description: description,
  );

  test('пачка пишется вся: счёт, категория, хэш, источник «Выписка»', () async {
    final int cafe = await env.category('Кафе и рестораны');
    final int count = await env.store.save(
      StatementImportBatch(
        entries: <StatementImportEntry>[
          StatementImportEntry(
            accountId: env.freedom,
            categoryId: cafe,
            entry: entry('COFFEE HUB', 500000),
          ),
          StatementImportEntry(
            accountId: env.freedom,
            entry: entry('IP DINARA', 409000),
          ),
        ],
      ),
    );
    expect(count, 2);

    final List<TransactionRow> saved = await env.rows();
    expect(saved, hasLength(2));
    final TransactionRow coffee = saved.firstWhere(
      (TransactionRow t) => t.note == 'COFFEE HUB',
    );
    expect(coffee.categoryId, cafe);
    expect(coffee.accountId, env.freedom);
    expect(coffee.source, TransactionSource.import);
    expect(coffee.importHash, entry('COFFEE HUB', 500000).importHash);
  });

  test('ошибка посередине — не записано ничего', () async {
    await expectLater(
      env.store.save(
        StatementImportBatch(
          entries: <StatementImportEntry>[
            StatementImportEntry(
              accountId: env.freedom,
              entry: entry('COFFEE HUB', 500000),
            ),
            // Такого счёта нет — внешний ключ не пустит.
            StatementImportEntry(
              accountId: 999,
              entry: entry('IP DINARA', 409000),
            ),
          ],
        ),
      ),
      throwsA(anything),
    );
    expect(await env.rows(), isEmpty);
  });
}
