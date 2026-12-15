import 'dart:io';

import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/capture/data/capture_directory.dart';
import 'package:aqsha/features/capture/data/capture_inbox_source.dart';
import 'package:aqsha/features/data_reset/data/local_data_reset.dart';
import 'package:aqsha/features/onboarding/domain/onboarding_flag.dart';
import 'package:aqsha/features/payments/data/payday_settings_repository_impl.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late AppDatabase db;
  late Directory tmp;
  late PaydaySettingsRepositoryImpl payday;
  late LocalDataReset reset;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    tmp = await Directory.systemTemp.createTemp('aqsha_reset');
    SharedPreferences.setMockInitialValues(<String, Object>{
      PaydaySettingsRepositoryImpl.key: 10,
      onboardedPrefKey: true,
      'theme_mode': 'dark',
    });
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    payday = PaydaySettingsRepositoryImpl(prefs);
    reset = LocalDataReset(db, CaptureDirectory.fixed(tmp), payday, prefs);
  });

  tearDown(() async {
    await db.close();
    await tmp.delete(recursive: true);
  });

  test('сброс удаляет все записи и возвращает стандартные категории', () async {
    final int defaults = (await db.select(db.categories).get()).length;
    final int catId = await db
        .into(db.categories)
        .insert(
          CategoriesCompanion.insert(
            nameKk: 'Спорт',
            nameRu: 'Спорт',
            type: EntryType.expense,
          ),
        );
    final int accId = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card),
        );
    await db
        .into(db.transactions)
        .insert(
          TransactionsCompanion.insert(
            accountId: accId,
            categoryId: Value<int?>(catId),
            amountMinor: 5000,
            type: EntryType.expense,
            date: DateTime(2026, 12, 1),
          ),
        );
    await db
        .into(db.budgets)
        .insert(BudgetsCompanion.insert(limitMinor: 100000));
    await db
        .into(db.merchantRules)
        .insert(
          MerchantRulesCompanion.insert(key: 'magnum', categoryId: catId),
        );

    await reset.resetAll();

    expect(await db.select(db.accounts).get(), isEmpty);
    expect(await db.select(db.transactions).get(), isEmpty);
    expect(await db.select(db.budgets).get(), isEmpty);
    expect(await db.select(db.merchantRules).get(), isEmpty);
    final List<CategoryRow> cats = await db.select(db.categories).get();
    expect(cats, hasLength(defaults));
    expect(cats.any((CategoryRow c) => c.nameRu == 'Спорт'), isFalse);
  });

  test('сброс очищает входящие автозаписи и день зарплаты', () async {
    final Directory inbox = Directory(
      p.join(tmp.path, CaptureInboxSource.folderName),
    );
    await inbox.create(recursive: true);
    await File(p.join(inbox.path, '1-a.json')).writeAsString('{}');

    await reset.resetAll();

    expect(await inbox.exists(), isFalse);
    expect(payday.manualDay, isNull);
  });

  test('после сброса снова приветствие, а тема остаётся', () async {
    await reset.resetAll();

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(onboardedPrefKey), isNull);
    expect(prefs.getString('theme_mode'), 'dark');
  });
}
