import 'package:aqsha/core/database/app_database.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'generated_migrations/schema.dart';

void main() {
  late SchemaVerifier verifier;

  setUpAll(() => verifier = SchemaVerifier(GeneratedHelper()));

  test('миграция 2 → 3: схема совпадает с эталоном, данные на месте', () async {
    final InitializedSchema schema = await verifier.schemaAt(2);
    schema.rawDatabase.execute(
      "INSERT INTO accounts (name, type) VALUES ('Kaspi Gold', 1)",
    );
    schema.rawDatabase.execute(
      "INSERT INTO categories (name_kk, name_ru, type) "
      "VALUES ('Азық-түлік', 'Продукты', 1)",
    );

    final AppDatabase db = AppDatabase.forTesting(schema.newConnection());
    await verifier.migrateAndValidate(db, 3);

    expect(await db.select(db.accounts).get(), hasLength(1));
    expect(await db.select(db.merchantRules).get(), isEmpty);
    expect(await db.select(db.sourceAccounts).get(), isEmpty);
    await db.close();
  });
}
