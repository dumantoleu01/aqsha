import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/merchant_rules/data/merchant_rules_repository_impl.dart';
import 'package:aqsha/features/merchant_rules/domain/merchant_rule.dart';
import 'package:aqsha/features/merchant_rules/presentation/cubit/merchant_rules_cubit.dart';
import 'package:aqsha/features/merchant_rules/presentation/cubit/merchant_rules_state.dart';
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
    await repo.remember(key: 'magnum', categoryId: food);
    await repo.remember(key: 'coffee boom', categoryId: cafe);
  });
  tearDown(() => db.close());

  MerchantRulesCubit cubit() =>
      MerchantRulesCubit(repo, CategoriesRepositoryImpl(db));

  Future<MerchantRulesLoaded> firstLoaded(MerchantRulesCubit c) async =>
      await c.stream.firstWhere(
            (MerchantRulesState s) => s is MerchantRulesLoaded,
          )
          as MerchantRulesLoaded;

  Matcher loaded({
    required List<String> keys,
    String query = '',
    Set<String> fresh = const <String>{},
    Map<String, int>? categoryOf,
  }) => isA<MerchantRulesLoaded>()
      .having(
        (MerchantRulesLoaded s) =>
            s.rules.map((MerchantRule r) => r.key).toList(),
        'keys',
        keys,
      )
      .having((MerchantRulesLoaded s) => s.query, 'query', query)
      .having(
        (MerchantRulesLoaded s) => <String>{
          for (final MerchantRule r in s.rules)
            if (s.fresh.contains(r.id)) r.key,
        },
        'fresh',
        fresh,
      )
      .having(
        (MerchantRulesLoaded s) => categoryOf == null
            ? null
            : <String, int>{
                for (final MerchantRule r in s.rules) r.key: r.categoryId,
              },
        'categories',
        categoryOf,
      )
      .having(
        (MerchantRulesLoaded s) => s.categories,
        'categories',
        isNotEmpty,
      );

  test('загрузка: свежие сверху, подсветки нет', () async {
    final MerchantRulesCubit c = cubit();
    await expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        loaded(keys: <String>['coffee boom', 'magnum']),
      ]),
    );
    await c.close();
  });

  test('новое правило появляется сверху с подсветкой', () async {
    final MerchantRulesCubit c = cubit();
    await firstLoaded(c);
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        loaded(
          keys: <String>['arbuz kz', 'coffee boom', 'magnum'],
          fresh: <String>{'arbuz kz'},
        ),
      ]),
    );
    await repo.remember(key: 'arbuz kz', categoryId: food);
    await states;
    await c.close();
  });

  test('поиск по месту без учёта регистра и знаков', () async {
    final MerchantRulesCubit c = cubit();
    await firstLoaded(c);
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        loaded(keys: <String>['coffee boom'], query: 'COFFEE-bo'),
        loaded(keys: <String>['coffee boom', 'magnum']),
      ]),
    );
    c.search('COFFEE-bo');
    c.search('');
    await states;
    await c.close();
  });

  test('смена категории и удаление', () async {
    final MerchantRulesCubit c = cubit();
    final MerchantRulesLoaded first = await firstLoaded(c);
    final MerchantRule magnum = first.rules.firstWhere(
      (MerchantRule r) => r.key == 'magnum',
    );
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        loaded(
          keys: <String>['coffee boom', 'magnum'],
          categoryOf: <String, int>{'coffee boom': cafe, 'magnum': cafe},
        ),
        loaded(keys: <String>['coffee boom']),
      ]),
    );
    await c.changeCategory(magnum.id, cafe);
    await c.delete(magnum.id);
    await states;
    await c.close();
  });
}
