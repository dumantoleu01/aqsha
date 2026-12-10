import 'dart:math' as math;

import 'package:drift/drift.dart';
import 'package:flutter/material.dart' show IconData, Icons;

import '../enums.dart';

/// Стартовая категория: имена (kk + ru), тип, значок, цвет и версия базы,
/// с которой она есть ([since]).
final class SeedCategory {
  const SeedCategory(
    this.nameKk,
    this.nameRu,
    this.type,
    this.icon,
    this.color, {
    this.since = 1,
  });

  final String nameKk;
  final String nameRu;
  final EntryType type;
  final IconData icon;
  final int color;

  /// Версия базы, в которой категория появилась: в старую базу её добавляет
  /// миграция ([addMissingCategories]).
  final int since;
}

const EntryType _out = EntryType.expense;
const EntryType _in = EntryType.income;

/// Стартовые категории в порядке экрана: расходы, потом доходы; «Другое» —
/// последняя в своём типе. Новым (база 8) цвета палитры не добавлялись:
/// «Покупки», «Автомобиль» и «Кредит» берут свободные у расходов цвета,
/// «Подписки» и «Переводы» повторяют «Образование» и «Дети».
const List<SeedCategory> defaultCategories = <SeedCategory>[
  SeedCategory('Азық-түлік', 'Продукты', _out, Icons.shopping_cart, 0xFF4CAF50),
  SeedCategory('Көлік', 'Транспорт', _out, Icons.directions_bus, 0xFF3F51B5),
  SeedCategory('Кафе', 'Кафе и рестораны', _out, Icons.restaurant, 0xFFFF9800),
  SeedCategory('Тұрғын үй', 'Жильё', _out, Icons.home, 0xFF795548),
  SeedCategory('Денсаулық', 'Здоровье', _out, Icons.local_hospital, 0xFFE91E63),
  SeedCategory('Киім', 'Одежда', _out, Icons.checkroom, 0xFF9C27B0),
  SeedCategory('Ойын-сауық', 'Развлечения', _out, Icons.movie, 0xFFF44336),
  SeedCategory('Байланыс', 'Связь', _out, Icons.wifi, 0xFF00BCD4),
  SeedCategory('Білім', 'Образование', _out, Icons.school, 0xFF009688),
  SeedCategory('Балалар', 'Дети', _out, Icons.child_care, 0xFFFFC107),
  SeedCategory('Сыйлықтар', 'Подарки', _out, Icons.card_giftcard, 0xFFCDDC39),
  SeedCategory(
    'Сатып алу',
    'Покупки',
    _out,
    Icons.shopping_bag,
    0xFF2E7D32,
    since: 8,
  ),
  SeedCategory(
    'Автокөлік',
    'Автомобиль',
    _out,
    Icons.directions_car,
    0xFF1565C0,
    since: 8,
  ),
  SeedCategory(
    'Жазылымдар',
    'Подписки',
    _out,
    Icons.autorenew,
    0xFF009688,
    since: 8,
  ),
  SeedCategory(
    'Аударымдар',
    'Переводы',
    _out,
    Icons.people,
    0xFFFFC107,
    since: 8,
  ),
  SeedCategory(
    'Несие',
    'Кредит',
    _out,
    Icons.account_balance,
    0xFFAD1457,
    since: 8,
  ),
  SeedCategory('Басқа', 'Другое', _out, Icons.category, 0xFF607D8B),
  SeedCategory('Жалақы', 'Зарплата', _in, Icons.payments, 0xFF2E7D32),
  SeedCategory('Қосымша табыс', 'Подработка', _in, Icons.work, 0xFF1565C0),
  SeedCategory('Сыйлық', 'Подарок', _in, Icons.redeem, 0xFFAD1457),
  SeedCategory(
    'Аударымдар',
    'Переводы',
    _in,
    Icons.people,
    0xFFFFC107,
    since: 8,
  ),
  SeedCategory('Басқа', 'Другое', _in, Icons.category, 0xFF607D8B),
];

/// Стартовые категории версии [since], которых в базе нет: та же пара «имя
/// без учёта регистра + тип», в архиве — тоже есть. Встают перед «Другое»
/// своего типа (её место минус один: при равном месте раньше — меньший
/// номер); нет «Другое» — в конец. Сырой SQL: миграция не зависит от
/// сгенерированных классов.
Future<void> addMissingCategories(
  DatabaseConnectionUser db, {
  required int since,
}) async {
  final List<QueryRow> rows = await db
      .customSelect('SELECT name_ru, type, sort_order FROM categories')
      .get();
  final Set<String> present = <String>{
    for (final QueryRow r in rows)
      _key(r.read<String>('name_ru'), r.read<int>('type')),
  };
  for (final SeedCategory c in defaultCategories) {
    if (c.since != since || !present.add(_key(c.nameRu, c.type.index))) {
      continue;
    }
    await db.customInsert(
      'INSERT INTO categories (name_kk, name_ru, type, icon_code_point, '
      'color_value, sort_order) VALUES (?, ?, ?, ?, ?, ?)',
      variables: <Variable<Object>>[
        Variable.withString(c.nameKk),
        Variable.withString(c.nameRu),
        Variable.withInt(c.type.index),
        Variable.withInt(c.icon.codePoint),
        Variable.withInt(c.color),
        Variable.withInt(_slotBeforeOther(rows, c.type)),
      ],
    );
  }
}

String _key(String nameRu, int type) => '$type|${nameRu.toLowerCase()}';

int _slotBeforeOther(List<QueryRow> rows, EntryType type) {
  final List<QueryRow> typed = <QueryRow>[
    for (final QueryRow r in rows)
      if (r.read<int>('type') == type.index) r,
  ];
  final Iterable<int> other = <int>[
    for (final QueryRow r in typed)
      if (r.read<String>('name_ru') == 'Другое') r.read<int>('sort_order'),
  ];
  if (other.isNotEmpty) return other.reduce(math.min) - 1;
  if (typed.isEmpty) return 0;
  return typed.map((QueryRow r) => r.read<int>('sort_order')).reduce(math.max) +
      1;
}
