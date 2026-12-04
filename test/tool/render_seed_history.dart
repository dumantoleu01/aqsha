import 'package:aqsha/core/enums.dart';

// История для «фотоаппарата»: полгода прошлых месяцев — для «Динамики»,
// «Статистики» и сравнения периодов.

/// Траты прошлого месяца: число, категория, сумма в тенге, место.
const List<(int, String, int, String)> _pastSpends =
    <(int, String, int, String)>[
      (3, 'Продукты', 18400, 'MAGNUM'),
      (8, 'Продукты', 22300, 'SMALL'),
      (14, 'Продукты', 16900, 'Galmart'),
      (21, 'Продукты', 19800, 'MAGNUM'),
      (5, 'Кафе и рестораны', 8600, 'Del Papa'),
      (12, 'Кафе и рестораны', 6400, 'Coffee Boom'),
      (19, 'Кафе и рестораны', 11200, 'Rumi'),
      (6, 'Транспорт', 7800, 'Yandex Go'),
      (17, 'Транспорт', 9600, 'Yandex Go'),
      (10, 'Здоровье', 6300, 'Europharma'),
      (24, 'Связь', 5990, 'Beeline'),
    ];

/// Насколько траты месяца k назад (с 1) отличаются от обычных, в процентах
/// — чтобы столбики «Динамики» были разной высоты.
const List<int> _pastPercents = <int>[96, 118, 88, 104, 92, 110];

/// Запись сида: дата, категория (русское имя), сумма в тенге, место, вид.
typedef SeedEntry =
    Future<void> Function(
      DateTime date,
      String category,
      int tenge,
      String merchant,
      EntryType type,
    );

/// Шесть прошлых месяцев: зарплата и аренда 1-го числа, обычные траты
/// (через месяц — одежда или подарки).
Future<void> seedPastMonths(SeedEntry add, DateTime today) async {
  for (int k = 1; k <= _pastPercents.length; k++) {
    DateTime at(int day, [int hour = 12]) =>
        DateTime(today.year, today.month - k, day, hour);
    await add(at(1, 9), 'Зарплата', 450000, 'ТОО «Работа»', EntryType.income);
    await add(at(1, 10), 'Жильё', 120000, 'Аренда', EntryType.expense);
    final int percent = _pastPercents[k - 1];
    for (final (int day, String category, int tenge, String merchant)
        in <(int, String, int, String)>[
          ..._pastSpends,
          k.isEven
              ? (15, 'Одежда', 24900, 'LC Waikiki')
              : (16, 'Подарки', 15000, 'Айгерим С.'),
        ]) {
      await add(
        at(day),
        category,
        tenge * percent ~/ 100,
        merchant,
        EntryType.expense,
      );
    }
  }
}
