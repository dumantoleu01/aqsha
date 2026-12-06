import 'daily_spend.dart';

/// Лампочка гирлянды «Жаңа жыл» — один день месяца.
enum Bulb {
  /// День ещё не наступил.
  unlit,

  /// Траты дня в пределах темпа дня (или темпа нет).
  lit,

  /// Траты дня выше темпа дня.
  over,
}

/// Гирлянда месяца: лампочка на каждый день. Прошедшие дни и сегодня горят;
/// день, когда потратили больше темпа дня ([targetMinor] / дней в месяце),
/// — красный. Без цели темпа просто горят все прошедшие дни.
List<Bulb> garlandBulbs(DailySpend daily, {required int? targetMinor}) {
  final int? perDay = targetMinor == null
      ? null
      : targetMinor ~/ daily.daysInMonth;
  return <Bulb>[
    for (int day = 1; day <= daily.daysInMonth; day++)
      if (daily.isFuture(day))
        Bulb.unlit
      else if (perDay != null && daily.byDayMinor[day - 1] > perDay)
        Bulb.over
      else
        Bulb.lit,
  ];
}
