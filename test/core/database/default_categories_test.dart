import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:flutter/material.dart' show Icons;
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase.forTesting(NativeDatabase.memory()));
  tearDown(() => db.close());

  /// Категории типа [type] в порядке экрана: sortOrder, потом id.
  Future<List<CategoryRow>> ordered(EntryType type) =>
      (db.select(db.categories)
            ..where(($CategoriesTable t) => t.type.equalsValue(type))
            ..orderBy(<OrderClauseGenerator<$CategoriesTable>>[
              ($CategoriesTable t) => OrderingTerm(expression: t.sortOrder),
              ($CategoriesTable t) => OrderingTerm(expression: t.id),
            ]))
          .get();

  test('новая установка: новые расходные категории — перед «Другое»', () async {
    expect(
      (await ordered(EntryType.expense)).map((CategoryRow c) => c.nameRu),
      <String>[
        'Продукты',
        'Транспорт',
        'Кафе и рестораны',
        'Жильё',
        'Здоровье',
        'Одежда',
        'Развлечения',
        'Связь',
        'Образование',
        'Дети',
        'Подарки',
        'Покупки',
        'Автомобиль',
        'Подписки',
        'Переводы',
        'Кредит',
        'Другое',
      ],
    );
  });

  test('новая установка: «Переводы» есть и в доходах', () async {
    expect(
      (await ordered(EntryType.income)).map((CategoryRow c) => c.nameRu),
      <String>['Зарплата', 'Подработка', 'Подарок', 'Переводы', 'Другое'],
    );
  });

  test('у новых категорий — казахское имя и свой значок', () async {
    final Map<String, CategoryRow> byRu = <String, CategoryRow>{
      for (final CategoryRow c in await ordered(EntryType.expense)) c.nameRu: c,
    };
    void check(String ru, String kk, int icon) {
      expect(byRu[ru]!.nameKk, kk, reason: ru);
      expect(byRu[ru]!.iconCodePoint, icon, reason: ru);
      expect(byRu[ru]!.colorValue, isNotNull, reason: ru);
    }

    check('Покупки', 'Сатып алу', Icons.shopping_bag.codePoint);
    check('Автомобиль', 'Автокөлік', Icons.directions_car.codePoint);
    check('Подписки', 'Жазылымдар', Icons.autorenew.codePoint);
    check('Переводы', 'Аударымдар', Icons.people.codePoint);
    check('Кредит', 'Несие', Icons.account_balance.codePoint);
  });
}
