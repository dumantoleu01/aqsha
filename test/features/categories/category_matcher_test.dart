import 'package:aqsha/core/database/default_categories.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/categories/domain/category.dart';
import 'package:aqsha/features/categories/domain/category_matcher.dart';
import 'package:aqsha/features/categories/domain/category_rules.dart';
import 'package:aqsha/features/merchant_rules/domain/merchant_key.dart';
import 'package:flutter_test/flutter_test.dart';

/// Стартовые категории с номерами по порядку — как после установки.
final List<Category> seeds = <Category>[
  for (final (int i, SeedCategory c) in defaultCategories.indexed)
    Category(id: i + 1, nameKk: c.nameKk, nameRu: c.nameRu, type: c.type),
];

/// Подсказанная категория (русское имя) или `null`.
String? guess(
  String description, {
  EntryType type = EntryType.expense,
  List<Category>? categories,
}) {
  final List<Category> list = categories ?? seeds;
  final int? id = suggestCategoryId(description, type, list);
  if (id == null) return null;
  final Category c = list.firstWhere((Category c) => c.id == id);
  expect(c.type, type, reason: 'тип категории = тип операции');
  return c.nameRu;
}

void expectGuesses(Map<String, String?> cases, {EntryType? type}) {
  for (final MapEntry<String, String?> c in cases.entries) {
    expect(
      guess(c.key, type: type ?? EntryType.expense),
      c.value,
      reason: c.key,
    );
  }
}

void main() {
  test('Kaspi Gold: расходы', () {
    expectGuesses(<String, String?>{
      'Tarlan Astana. Оплата проезда': 'Транспорт',
      'YANDEX.GO': 'Транспорт',
      'ИП ИНДИВИДУАЛЬНЫЙ ПРЕДПРИНИМАТЕЛЬ "BAZZA LOGISTICS"': null,
      'ИП LIFE': null,
      'Әсем Ж.': 'Переводы',
      'Нұрлан Ə.': 'Переводы', // латинская «ə», как в PDF Kaspi
      'Оплата парковки Астаны (ЦОДД)': 'Автомобиль',
      'TOO "KASPI MAGAZIN"': 'Покупки',
      'В Магазине на Kaspi.kz': 'Покупки',
      'PINDUODUO Курсовая разница': 'Покупки',
      'PINDUODUO': 'Покупки',
      'Оплата Kaspi Кредита': 'Кредит',
      'Asyr catering': 'Кафе и рестораны',
      'Аптека низких цен': 'Здоровье',
      'ТОО "AURORA Limited"': null,
      'Happy Cake': 'Кафе и рестораны',
    });
  });

  test('Kaspi Gold: пополнения — переводы людей и с другой карты', () {
    expectGuesses(<String, String?>{
      'Дана Т.': 'Переводы',
      'Əлия Ə.': 'Переводы',
      'С карты другого банка': 'Переводы',
      'ИП LIFE': null, // возврат покупки
      'YANDEX.GO': null, // возврат: «Транспорт» — только расход
    }, type: EntryType.income);
  });

  test('Freedom: расходы', () {
    expectGuesses(<String, String?>{
      'COFFEE HUB ASTANA KZ': 'Кафе и рестораны',
      'PEKARNYA BULKA Nur-Sultan KZ': 'Кафе и рестораны',
      'ARAY ALMATY KZ': null,
      'OKADZAKI RESTOURANT ASTANA KZ': 'Кафе и рестораны',
      'APPLE.COM BILL CORK IE': 'Подписки',
      'NOMAD OIL NUR-SULTAN KZ': 'Автомобиль',
      'IP CASH MOYKA ASTANA KZ': 'Автомобиль',
      'TOO "SALAMAT PLUS" ASTANA KZ': null,
      'GALMART SUPERMARKET KASS ASTANA KZ': 'Продукты',
      'AZS Z-502 KASSA 2 ASTANA': 'Автомобиль',
      'TOO "BERKUT KAZAHSTAN" ASTANA KZ': null,
      'FILIAL TOO PKF "ATRIUM" ASTANA': null,
      'Сәуле А.': 'Переводы',
      'Перевод с карты на карту': 'Переводы',
      'Между своими счетами': 'Переводы',
      'ТОО "Ticketon Events" (Тикетон Евентс) За оплату билета/услугу '
              '/продукты/товар заказ 112f188f ticketon':
          'Развлечения',
    });
    expectGuesses(<String, String?>{
      'Между своими счетами': 'Переводы',
      'Пополнение.': null,
      'Зачислить': null,
    }, type: EntryType.income);
  });

  test('Halyk: строки из выписки ZenPlugins', () {
    expectGuesses(<String, String?>{
      'DIONA SHOP': 'Покупки',
      'GASTRONOM SUPERMARKET': 'Продукты',
      'MAGNUM.AF21.KASSA- 2': 'Продукты',
      'NNT*kartina.tv': 'Подписки',
      'Ежемесячная комиссия за обслуживание карточки': null,
      'Перевод на другую карту': 'Переводы',
    });
    expect(guess('Поступление перевода', type: EntryType.income), 'Переводы');
  });

  test('бренды раньше общих слов, общие слова раньше перевода', () {
    expectGuesses(<String, String?>{
      'YANDEX.EDA': 'Кафе и рестораны',
      'YANDEX*PLUS': 'Подписки',
      'YANDEX 4121 GO': 'Транспорт',
      'Magnum магазин': 'Продукты',
      'Перевод в оплату кредита': 'Кредит',
      'Аптека магазин': 'Здоровье',
    });
  });

  test('слово целиком, «*» — любое окончание', () {
    expectGuesses(<String, String?>{
      'TOYOTA CENTER ASTANA': null, // не «toy»
      'KIZIL ZHAR': null, // не «izi»
      'BUSINESS CENTER': null, // не «bus»
      'SPARTAK': null, // не «spar»
      'Аптеки Плюс': 'Здоровье', // «аптек*»
      'Мейрамхан Т.': 'Переводы', // имя, а не «мейрамхана*»
    });
  });

  test('имя с инициалом — перевод; ИП и ТОО — нет', () {
    expectGuesses(<String, String?>{
      'Анна-Мария К.': 'Переводы',
      'ИП Ахметов А.': null,
      'TOO Arman K.': null,
      'Самат': null,
      'Самат С': null,
    });
  });

  test('категория правила: по имени без регистра, того же типа, не архив', () {
    final List<Category> renamed = <Category>[
      for (final Category c in seeds)
        if (c.nameRu == 'Кредит') c.copyWith(nameRu: 'кредит') else c,
    ];
    expect(guess('Оплата Kaspi Кредита', categories: renamed), 'кредит');
    final List<Category> archived = <Category>[
      for (final Category c in seeds)
        c.nameRu == 'Автомобиль' ? c.copyWith(isArchived: true) : c,
    ];
    expect(guess('AZS Z-502', categories: archived), isNull);
    expect(guess('Зарплата за ноябрь', type: EntryType.income), 'Зарплата');
    expect(guess('Зарплата за ноябрь'), isNull);
  });

  test('«Мои места» важнее словаря: ключ продавца целиком, тот же тип', () {
    int id(String ru, [EntryType type = EntryType.expense]) =>
        seeds.firstWhere((Category c) => c.nameRu == ru && c.type == type).id;
    final Map<String, int> places = <String, int>{
      'coffee hub astana kz': id('Продукты'),
      'ip dinara taraz kz': id('Одежда'),
      'yandex go': id('Зарплата', EntryType.income),
    };
    int? place(String d, [EntryType type = EntryType.expense]) =>
        suggestCategoryId(d, type, seeds, places: places);

    expect(place('COFFEE HUB ASTANA KZ'), id('Продукты')); // словарь — Кафе
    expect(place('IP DINARA, TARAZ KZ'), id('Одежда'));
    expect(place('COFFEE HUB'), id('Кафе и рестораны')); // не целиком
    // Место с категорией другого типа молчит — дальше словарь.
    expect(place('YANDEX.GO'), id('Транспорт'));
    final List<Category> archived = <Category>[
      for (final Category c in seeds)
        c.nameRu == 'Одежда' ? c.copyWith(isArchived: true) : c,
    ];
    expect(
      suggestCategoryId(
        'IP DINARA TARAZ KZ',
        EntryType.expense,
        archived,
        places: places,
      ),
      isNull,
    );
  });

  test(
    'словарь: категории — стартовые, слова нормализованы и не повторяются',
    () {
      final Set<String> names = <String>{
        for (final SeedCategory c in defaultCategories) c.nameRu,
      };
      final Set<String> seen = <String>{};
      for (final CategoryRule r in categoryRules) {
        expect(names, contains(r.categoryRu));
        for (final String w in r.words) {
          final String core = w.endsWith('*')
              ? w.substring(0, w.length - 1)
              : w;
          expect(MerchantKey.normalize(core), core, reason: w);
          expect(seen.add(w), isTrue, reason: 'повтор: $w');
        }
      }
    },
  );

  test('слова для окошка на iPhone: ключ с «*», id своей категории', () {
    final List<Category> expense = <Category>[
      for (final Category c in seeds)
        if (c.type == EntryType.expense && c.nameRu != 'Связь') c,
    ];
    int id(String ru) => expense.firstWhere((Category c) => c.nameRu == ru).id;
    final Map<String, int> keys = keywordCategoryIds(expense);
    expect(keys['magnum'], id('Продукты'));
    expect(keys['аптек*'], id('Здоровье'));
    expect(keys['yandex eda'], id('Кафе и рестораны'));
    expect(keys.containsKey('beeline'), isFalse); // «Связи» нет в списке
    final List<String> order = keys.keys.toList();
    expect(order.indexOf('yandex eda'), lessThan(order.indexOf('yandex')));
  });
}
