import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart' hide Table, Column;
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../features/categories/data/fill_imported_categories.dart';
import '../enums.dart';
import 'default_categories.dart';
import 'tables/accounts_table.dart';
import 'tables/budgets_table.dart';
import 'tables/categories_table.dart';
import 'tables/merchant_rules_table.dart';
import 'tables/payment_marks_table.dart';
import 'tables/recurring_payments_table.dart';
import 'tables/source_accounts_table.dart';
import 'tables/transactions_table.dart';

part 'app_database.g.dart';

/// Локальная БД приложения (SQLite через Drift).
@lazySingleton
@DriftDatabase(
  tables: <Type>[
    Accounts,
    Categories,
    Transactions,
    Budgets,
    MerchantRules,
    SourceAccounts,
    RecurringPayments,
    PaymentMarks,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// Конструктор для тестов (in-memory БД).
  @visibleForTesting
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 8;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
          await _seedDefaultCategories();
        },
        onUpgrade: (Migrator m, int from, int to) async {
          if (from < 2) {
            await m.addColumn(transactions, transactions.importHash);
          }
          if (from < 3) {
            await m.createTable(merchantRules);
            await m.createTable(sourceAccounts);
          }
          if (from < 4) {
            await m.addColumn(transactions, transactions.transferAccountId);
          }
          if (from < 5) {
            // Общий бюджет месяца — бюджет без категории: category_id
            // теперь может быть пустым (таблица пересоздаётся с данными).
            await m.alterTable(TableMigration(budgets));
          }
          if (from < 6) {
            await m.createTable(recurringPayments);
            await m.createTable(paymentMarks);
          }
          if (from < 7) {
            await m.addColumn(accounts, accounts.lastDigits);
          }
          if (from < 8) {
            // Покупки, Автомобиль, Подписки, Переводы, Кредит.
            await addMissingCategories(this, since: 8);
            // Старые операции из выписок без категории — по местам и словарю.
            await fillImportedCategories(this);
          }
        },
        beforeOpen: (OpeningDetails details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  /// Стирает все записи и возвращает стандартные категории — как после
  /// первой установки. Одна транзакция: либо всё, либо ничего.
  Future<void> wipeAll() => transaction(() async {
    // Порядок — от зависимых таблиц к тем, на кого они ссылаются.
    await delete(merchantRules).go();
    await delete(sourceAccounts).go();
    await delete(paymentMarks).go();
    await delete(recurringPayments).go();
    await delete(transactions).go();
    await delete(budgets).go();
    await delete(accounts).go();
    await delete(categories).go();
    await _seedDefaultCategories();
  });

  Future<void> _seedDefaultCategories() async {
    await batch((Batch b) => b.insertAll(categories, _defaultCategories));
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final Directory dir = await getApplicationDocumentsDirectory();
    final File file = File(p.join(dir.path, 'aqsha.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}

/// Стартовые категории ([defaultCategories]) для вставки: место внутри
/// типа — по порядку списка.
List<CategoriesCompanion> get _defaultCategories {
  final Map<EntryType, int> next = <EntryType, int>{};
  return <CategoriesCompanion>[
    for (final SeedCategory c in defaultCategories)
      CategoriesCompanion.insert(
        nameKk: c.nameKk,
        nameRu: c.nameRu,
        type: c.type,
        iconCodePoint: Value<int?>(c.icon.codePoint),
        colorValue: Value<int?>(c.color),
        sortOrder: Value<int>(
          next.update(c.type, (int n) => n + 1, ifAbsent: () => 0),
        ),
      ),
  ];
}
