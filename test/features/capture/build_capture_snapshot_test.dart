import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/capture/data/capture_settings_repository_impl.dart';
import 'package:aqsha/features/capture/domain/build_capture_snapshot.dart';
import 'package:aqsha/features/capture/domain/capture_settings.dart';
import 'package:aqsha/features/capture/domain/capture_snapshot.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/merchant_rules/data/merchant_rules_repository_impl.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late AppDatabase db;
  late BuildCaptureSnapshot build;
  late MerchantRulesRepositoryImpl rules;
  late TransactionsRepositoryImpl tx;
  late CategoriesRepositoryImpl categories;
  late int accountId;
  final DateTime now = DateTime(2026, 12, 3, 12);

  Future<int> cat(String nameRu, [EntryType type = EntryType.expense]) async =>
      (await db.select(db.categories).get())
          .firstWhere((CategoryRow c) => c.nameRu == nameRu && c.type == type)
          .id;

  Future<void> spend(int categoryId, DateTime date) => tx.createTransaction(
    accountId: accountId,
    categoryId: categoryId,
    amountMinor: 100,
    type: EntryType.expense,
    date: date,
  );

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'capture.popupMode': 'choice',
      'capture.showRecordedToast': false,
    });
    db = AppDatabase.forTesting(NativeDatabase.memory());
    rules = MerchantRulesRepositoryImpl(db);
    tx = TransactionsRepositoryImpl(db);
    categories = CategoriesRepositoryImpl(db);
    build = BuildCaptureSnapshot(
      categories,
      tx,
      rules,
      CaptureSettingsRepositoryImpl(await SharedPreferences.getInstance()),
    );
    accountId = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card),
        );
  });
  tearDown(() => db.close());

  test('язык и настройки попадают в снимок', () async {
    final CaptureSnapshot s = await build(lang: 'kk', now: now);
    expect(s.version, 1);
    expect(s.lang, 'kk');
    expect(s.popupMode, CapturePopupMode.choice);
    expect(s.showRecordedToast, isFalse);
    expect(s.theme, 'system');
  });

  test('тема приложения попадает в снимок (окошко в той же теме)', () async {
    final CaptureSnapshot s = await build(lang: 'ru', theme: 'dark', now: now);
    expect(s.theme, 'dark');
  });

  test(
    'категории: только расходные и активные, по убыванию usage за 90 дней',
    () async {
      final int cafe = await cat('Кафе и рестораны');
      final int food = await cat('Продукты');
      final int health = await cat('Здоровье');
      await spend(cafe, now.subtract(const Duration(days: 1)));
      await spend(cafe, now.subtract(const Duration(days: 2)));
      await spend(food, now.subtract(const Duration(days: 3)));
      await spend(food, now.subtract(const Duration(days: 120))); // вне окна
      await categories.archiveCategory(health);

      final CaptureSnapshot s = await build(lang: 'ru', now: now);
      final List<int> ids = s.categories
          .map((SnapshotCategory c) => c.id)
          .toList();
      expect(ids.take(2), <int>[cafe, food]);
      expect(ids, isNot(contains(health)));
      expect(ids, isNot(contains(await cat('Зарплата', EntryType.income))));
      expect(s.categories.first.usage, 2);
      expect(s.categories[1].usage, 1);
      expect(s.categories.first.name, 'Кафе и рестораны');
      expect(s.categories.first.symbol, 'fork.knife');
      expect(s.categories.first.color, 0xFFFF9800);
    },
  );

  test('имя категории — на языке снимка', () async {
    final CaptureSnapshot s = await build(lang: 'kk', now: now);
    expect(
      s.categories.map((SnapshotCategory c) => c.name),
      contains('Азық-түлік'),
    );
  });

  test('rules — только для категорий из снимка', () async {
    final int food = await cat('Продукты');
    final int salary = await cat('Зарплата', EntryType.income);
    await rules.remember(key: 'magnum', categoryId: food);
    await rules.remember(key: 'employer', categoryId: salary);

    final CaptureSnapshot s = await build(lang: 'ru', now: now);
    expect(s.rules, <SnapshotKey>[
      SnapshotKey(key: 'magnum', categoryId: food),
    ]);
  });

  test(
    'keywords из category_matcher: ключи нормализованы, id подставлены',
    () async {
      final CaptureSnapshot s = await build(lang: 'ru', now: now);
      final Map<String, int> kw = <String, int>{
        for (final SnapshotKey k in s.keywords) k.key: k.categoryId,
      };
      expect(kw['magnum'], await cat('Продукты'));
      expect(kw['lc waikiki'], await cat('Одежда'));
      expect(kw.containsKey('зарплата'), isFalse); // доходная категория
    },
  );

  test('toJson — ровно ключи контракта', () async {
    final Map<String, dynamic> json = (await build(
      lang: 'ru',
      now: now,
    )).toJson();
    expect(json.keys.toSet(), <String>{
      'version',
      'lang',
      'popupMode',
      'showRecordedToast',
      'theme',
      'categories',
      'rules',
      'keywords',
    });
    expect(json['popupMode'], 'choice');
    final Map<String, dynamic> c =
        (json['categories'] as List<dynamic>).first as Map<String, dynamic>;
    expect(c.keys.toSet(), <String>{'id', 'name', 'symbol', 'color', 'usage'});
  });
}
