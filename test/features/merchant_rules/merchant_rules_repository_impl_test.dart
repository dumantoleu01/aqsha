import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/merchant_rules/data/merchant_rules_repository_impl.dart';
import 'package:aqsha/features/merchant_rules/domain/merchant_rule.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late MerchantRulesRepositoryImpl repo;
  late int food;
  late int cafe;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = MerchantRulesRepositoryImpl(db);
    final List<CategoryRow> cats = await db.select(db.categories).get();
    food = cats.firstWhere((CategoryRow c) => c.nameRu == 'Продукты').id;
    cafe = cats
        .firstWhere((CategoryRow c) => c.nameRu == 'Кафе и рестораны')
        .id;
  });
  tearDown(() => db.close());

  test('нет правила → null', () async {
    expect(await repo.findCategoryId('magnum'), isNull);
  });

  test('remember создаёт правило с hits = 1', () async {
    await repo.remember(key: 'magnum', categoryId: food);
    expect(await repo.findCategoryId('magnum'), food);
    final List<MerchantRule> rules = await repo.watchRules().first;
    expect(rules.single.hits, 1);
  });

  test('повторный remember: hits++ и категория обновляется', () async {
    await repo.remember(key: 'magnum', categoryId: food);
    await repo.remember(key: 'magnum', categoryId: cafe);
    final List<MerchantRule> rules = await repo.watchRules().first;
    expect(rules, hasLength(1));
    expect(rules.single.hits, 2);
    expect(rules.single.categoryId, cafe);
  });

  test('«Для себя» место не запоминает и старое место не трогает', () async {
    Future<int> own(String ru, String kk) => db
        .into(db.categories)
        .insert(
          CategoriesCompanion.insert(
            nameKk: kk,
            nameRu: ru,
            type: EntryType.expense,
          ),
        );
    final int self = await own('Для себя', 'Өзіме');
    final int selfKk = await own(' ДЛЯ СЕБЯ ', 'өзіме');

    await repo.remember(key: 'zara', categoryId: self);
    expect(await repo.watchRules().first, isEmpty);

    await repo.remember(key: 'magnum', categoryId: food);
    await repo.remember(key: 'magnum', categoryId: selfKk);
    final List<MerchantRule> rules = await repo.watchRules().first;
    expect(rules.single.categoryId, food);
    expect(rules.single.hits, 1);
  });

  test('удаление категории удаляет её правила (cascade)', () async {
    await repo.remember(key: 'magnum', categoryId: food);
    await (db.delete(
      db.categories,
    )..where(($CategoriesTable t) => t.id.equals(food))).go();
    expect(await repo.findCategoryId('magnum'), isNull);
  });

  test('ключ уникален на уровне БД', () async {
    await repo.remember(key: 'kfc', categoryId: cafe);
    expect(
      () => db
          .into(db.merchantRules)
          .insert(MerchantRulesCompanion.insert(key: 'kfc', categoryId: food)),
      throwsA(isA<Exception>()),
    );
  });

  test('changeCategory меняет категорию, не трогая hits', () async {
    await repo.remember(key: 'magnum', categoryId: food);
    await repo.remember(key: 'magnum', categoryId: food);
    final int id = (await repo.watchRules().first).single.id;

    await repo.changeCategory(id, cafe);

    final MerchantRule rule = (await repo.watchRules().first).single;
    expect(rule.categoryId, cafe);
    expect(rule.hits, 2);
  });

  test('deleteRule удаляет только указанное правило', () async {
    await repo.remember(key: 'magnum', categoryId: food);
    await repo.remember(key: 'kfc', categoryId: cafe);
    final int magnum = (await repo.watchRules().first)
        .firstWhere((MerchantRule r) => r.key == 'magnum')
        .id;

    await repo.deleteRule(magnum);

    expect(await repo.findCategoryId('magnum'), isNull);
    expect(await repo.findCategoryId('kfc'), cafe);
  });
}
