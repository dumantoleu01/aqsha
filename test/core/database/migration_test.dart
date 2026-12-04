import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'generated_migrations/schema.dart';

void main() {
  late SchemaVerifier verifier;

  setUpAll(() => verifier = SchemaVerifier(GeneratedHelper()));

  test('миграция 2 → 5: схема совпадает с эталоном, данные на месте', () async {
    final InitializedSchema schema = await verifier.schemaAt(2);
    schema.rawDatabase.execute(
      "INSERT INTO accounts (name, type) VALUES ('Kaspi Gold', 1)",
    );
    schema.rawDatabase.execute(
      "INSERT INTO categories (name_kk, name_ru, type) "
      "VALUES ('Азық-түлік', 'Продукты', 1)",
    );

    final AppDatabase db = AppDatabase.forTesting(schema.newConnection());
    await verifier.migrateAndValidate(db, 5);

    expect(await db.select(db.accounts).get(), hasLength(1));
    expect(await db.select(db.merchantRules).get(), isEmpty);
    expect(await db.select(db.sourceAccounts).get(), isEmpty);
    await db.close();
  });

  test('миграция 3 → 5: колонка перевода, старые операции на месте', () async {
    final InitializedSchema schema = await verifier.schemaAt(3);
    schema.rawDatabase
      ..execute("INSERT INTO accounts (name, type) VALUES ('Kaspi Gold', 1)")
      ..execute(
        'INSERT INTO transactions (account_id, amount_minor, type, date, '
        "source, import_hash) VALUES (1, 350000, 1, 1764806400, 1, 'cap:A')",
      );

    final AppDatabase db = AppDatabase.forTesting(schema.newConnection());
    await verifier.migrateAndValidate(db, 5);

    final TransactionRow old = await db.select(db.transactions).getSingle();
    expect(old.amountMinor, 350000);
    expect(old.type, EntryType.expense);
    expect(old.source, TransactionSource.autoPush);
    expect(old.importHash, 'cap:A');
    expect(old.transferAccountId, isNull);
    await db.close();
  });

  test('миграция 4 → 5: бюджет может быть без категории (общий)', () async {
    final InitializedSchema schema = await verifier.schemaAt(4);
    schema.rawDatabase
      ..execute(
        "INSERT INTO categories (name_kk, name_ru, type) "
        "VALUES ('Азық-түлік', 'Продукты', 1)",
      )
      ..execute(
        'INSERT INTO budgets (category_id, period, limit_minor) '
        'VALUES (1, 1, 9000000)',
      );

    final AppDatabase db = AppDatabase.forTesting(schema.newConnection());
    await verifier.migrateAndValidate(db, 5);

    final BudgetRow old = await db.select(db.budgets).getSingle();
    expect(old.categoryId, 1);
    expect(old.period, BudgetPeriod.month);
    expect(old.limitMinor, 9000000);
    await db
        .into(db.budgets)
        .insert(BudgetsCompanion.insert(limitMinor: 30000000));
    expect(
      (await db.select(db.budgets).get()).map((BudgetRow b) => b.categoryId),
      <int?>[1, null],
    );
    await db.close();
  });
}
