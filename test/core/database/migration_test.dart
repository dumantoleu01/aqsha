import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:drift/drift.dart'
    show OrderClauseGenerator, OrderingTerm, Value;
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'generated_migrations/schema.dart';

void main() {
  late SchemaVerifier verifier;

  setUpAll(() => verifier = SchemaVerifier(GeneratedHelper()));

  test('миграция 2 → 8: схема совпадает с эталоном, данные на месте', () async {
    final InitializedSchema schema = await verifier.schemaAt(2);
    schema.rawDatabase.execute(
      "INSERT INTO accounts (name, type) VALUES ('Kaspi Gold', 1)",
    );
    schema.rawDatabase.execute(
      "INSERT INTO categories (name_kk, name_ru, type) "
      "VALUES ('Азық-түлік', 'Продукты', 1)",
    );

    final AppDatabase db = AppDatabase.forTesting(schema.newConnection());
    await verifier.migrateAndValidate(db, 8);

    expect(await db.select(db.accounts).get(), hasLength(1));
    expect(await db.select(db.merchantRules).get(), isEmpty);
    expect(await db.select(db.sourceAccounts).get(), isEmpty);
    await db.close();
  });

  test('миграция 3 → 8: колонка перевода, старые операции на месте', () async {
    final InitializedSchema schema = await verifier.schemaAt(3);
    schema.rawDatabase
      ..execute("INSERT INTO accounts (name, type) VALUES ('Kaspi Gold', 1)")
      ..execute(
        'INSERT INTO transactions (account_id, amount_minor, type, date, '
        "source, import_hash) VALUES (1, 350000, 1, 1764806400, 1, 'cap:A')",
      );

    final AppDatabase db = AppDatabase.forTesting(schema.newConnection());
    await verifier.migrateAndValidate(db, 8);

    final TransactionRow old = await db.select(db.transactions).getSingle();
    expect(old.amountMinor, 350000);
    expect(old.type, EntryType.expense);
    expect(old.source, TransactionSource.autoPush);
    expect(old.importHash, 'cap:A');
    expect(old.transferAccountId, isNull);
    await db.close();
  });

  test('миграция 4 → 8: бюджет может быть без категории (общий)', () async {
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
    await verifier.migrateAndValidate(db, 8);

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

  test(
    'миграция 5 → 8: обязательные платежи и отметки, данные на месте',
    () async {
      final InitializedSchema schema = await verifier.schemaAt(5);
      schema.rawDatabase
        ..execute("INSERT INTO accounts (name, type) VALUES ('Kaspi Gold', 1)")
        ..execute(
          'INSERT INTO transactions (account_id, amount_minor, type, date) '
          'VALUES (1, 4165000, 1, 1766188800)',
        );

      final AppDatabase db = AppDatabase.forTesting(schema.newConnection());
      await verifier.migrateAndValidate(db, 8);

      expect(await db.select(db.transactions).get(), hasLength(1));
      final int paymentId = await db
          .into(db.recurringPayments)
          .insert(
            RecurringPaymentsCompanion.insert(
              name: 'Kaspi рассрочка',
              kind: PaymentKind.installment,
              amountMinor: 4165000,
              accountId: 1,
              frequency: PaymentFrequency.monthly,
              scheduleDay: 20,
              startDate: DateTime(2026, 12, 1),
            ),
          );
      await db
          .into(db.paymentMarks)
          .insert(
            PaymentMarksCompanion.insert(
              paymentId: paymentId,
              period: '2026-12',
              transactionId: const Value<int?>(1),
            ),
          );
      final RecurringPaymentRow p = await db
          .select(db.recurringPayments)
          .getSingle();
      expect(p.reminder, PaymentReminder.off);
      expect(p.paidBeforeCount, 0);
      expect(p.isArchived, isFalse);
      expect((await db.select(db.paymentMarks).getSingle()).transactionId, 1);
      await db.close();
    },
  );

  test(
    'миграция 6 → 8: «последние 4 цифры» у счёта, данные на месте',
    () async {
      final InitializedSchema schema = await verifier.schemaAt(6);
      schema.rawDatabase
        ..execute("INSERT INTO accounts (name, type) VALUES ('Freedom', 1)")
        ..execute(
          'INSERT INTO transactions (account_id, amount_minor, type, date) '
          'VALUES (1, 500000, 1, 1765152000)',
        );

      final AppDatabase db = AppDatabase.forTesting(schema.newConnection());
      await verifier.migrateAndValidate(db, 8);

      final AccountRow old = await db.select(db.accounts).getSingle();
      expect(old.name, 'Freedom');
      expect(old.lastDigits, isNull);
      expect(await db.select(db.transactions).get(), hasLength(1));
      await (db.update(db.accounts)..where((t) => t.id.equals(old.id))).write(
        const AccountsCompanion(lastDigits: Value<String?>('0707')),
      );
      expect((await db.select(db.accounts).getSingle()).lastDigits, '0707');
      await db.close();
    },
  );

  test('миграция 7 → 8: новые категории перед «Другое», свои и архивные '
      'не задваиваются', () async {
    final InitializedSchema schema = await verifier.schemaAt(7);
    void category(String kk, String ru, int type, int sort, {int arch = 0}) =>
        schema.rawDatabase.execute(
          'INSERT INTO categories (name_kk, name_ru, type, sort_order, '
          "is_archived) VALUES ('$kk', '$ru', $type, $sort, $arch)",
        );
    category('Несие', 'кредит', 1, 0); // своя, другим регистром
    category('Жазылым', 'Подписки', 1, 5, arch: 1); // в архиве
    category('Сыйлықтар', 'Подарки', 1, 10);
    category('Басқа', 'Другое', 1, 11);
    category('Сыйлық', 'Подарок', 0, 2);
    category('Басқа', 'Другое', 0, 3);

    final AppDatabase db = AppDatabase.forTesting(schema.newConnection());
    await verifier.migrateAndValidate(db, 8);

    Future<List<String>> names(EntryType type) async => <String>[
      for (final CategoryRow c
          in await (db.select(db.categories)
                ..where(($CategoriesTable t) => t.type.equalsValue(type))
                ..orderBy(<OrderClauseGenerator<$CategoriesTable>>[
                  ($CategoriesTable t) => OrderingTerm(expression: t.sortOrder),
                  ($CategoriesTable t) => OrderingTerm(expression: t.id),
                ]))
              .get())
        c.nameRu,
    ];
    expect(await names(EntryType.expense), <String>[
      'кредит',
      'Подписки',
      'Подарки',
      'Покупки',
      'Автомобиль',
      'Переводы',
      'Другое',
    ]);
    expect(await names(EntryType.income), <String>[
      'Подарок',
      'Переводы',
      'Другое',
    ]);
    await db.close();
  });
}
