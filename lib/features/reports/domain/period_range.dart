import 'package:equatable/equatable.dart';

/// Тип периода в «Отчётах»: неделя (с понедельника), месяц, год или свой
/// диапазон дней.
enum PeriodType { week, month, year, custom }

/// Период отчёта: полуинтервал дней `[start, end)` — с полуночи первого дня
/// до полуночи дня после последнего. Соседние периоды — того же типа
/// (у своего — той же длины вплотную).
class PeriodRange extends Equatable {
  const PeriodRange._(this.type, this.start, this.end);

  /// Неделя, месяц или год, в котором лежит [date]. Для своего периода —
  /// [PeriodRange.custom].
  factory PeriodRange.of(PeriodType type, DateTime date) {
    final DateTime day = _day(date);
    return switch (type) {
      PeriodType.week => _week(
        DateTime(day.year, day.month, day.day - (day.weekday - 1)),
      ),
      PeriodType.month => PeriodRange._(
        type,
        DateTime(day.year, day.month),
        DateTime(day.year, day.month + 1),
      ),
      PeriodType.year => PeriodRange._(
        type,
        DateTime(day.year),
        DateTime(day.year + 1),
      ),
      PeriodType.custom => PeriodRange.custom(day, day),
    };
  }

  /// Свой период: с [first] по [last] включительно (порядок не важен).
  factory PeriodRange.custom(DateTime first, DateTime last) {
    final DateTime a = _day(first);
    final DateTime b = _day(last);
    final (DateTime from, DateTime to) = a.isAfter(b) ? (b, a) : (a, b);
    return PeriodRange._(
      PeriodType.custom,
      from,
      DateTime(to.year, to.month, to.day + 1),
    );
  }

  /// [count] последних периодов типа [type] по сегодняшний включительно:
  /// старые — первыми.
  static List<PeriodRange> recent(
    PeriodType type, {
    required DateTime today,
    required int count,
  }) {
    final PeriodRange current = PeriodRange.of(type, today);
    return <PeriodRange>[
      for (int i = count - 1; i >= 0; i--) current.shift(-i),
    ];
  }

  final PeriodType type;

  /// Полночь первого дня.
  final DateTime start;

  /// Полночь дня после последнего (в период не входит).
  final DateTime end;

  /// Полночь последнего дня.
  DateTime get last => DateTime(end.year, end.month, end.day - 1);

  /// Дней в периоде.
  int get days => _daysBetween(start, end);

  PeriodRange get previous => shift(-1);

  PeriodRange get next => shift(1);

  /// Период на [n] шагов вперёд (отрицательное — назад).
  PeriodRange shift(int n) => switch (type) {
    PeriodType.week => _week(
      DateTime(start.year, start.month, start.day + 7 * n),
    ),
    PeriodType.month => PeriodRange._(
      type,
      DateTime(start.year, start.month + n),
      DateTime(start.year, start.month + n + 1),
    ),
    PeriodType.year => PeriodRange._(
      type,
      DateTime(start.year + n),
      DateTime(start.year + n + 1),
    ),
    PeriodType.custom => PeriodRange._(
      type,
      DateTime(start.year, start.month, start.day + days * n),
      DateTime(end.year, end.month, end.day + days * n),
    ),
  };

  bool contains(DateTime date) => !date.isBefore(start) && date.isBefore(end);

  /// Идёт ли период сейчас.
  bool isCurrent(DateTime now) => contains(now);

  /// Сколько дней периода прошло к [now], включая сегодня: прошедший —
  /// все, идущий — по сегодня, будущий — ноль.
  int elapsedDays(DateTime now) {
    if (now.isBefore(start)) return 0;
    if (!now.isBefore(end)) return days;
    return _daysBetween(start, _day(now)) + 1;
  }

  /// Первые [count] дней периода (не дальше его конца) — как свой период.
  PeriodRange firstDays(int count) {
    final DateTime cut = DateTime(start.year, start.month, start.day + count);
    return PeriodRange._(
      PeriodType.custom,
      start,
      cut.isAfter(end) ? end : cut,
    );
  }

  static PeriodRange _week(DateTime monday) => PeriodRange._(
    PeriodType.week,
    monday,
    DateTime(monday.year, monday.month, monday.day + 7),
  );

  static DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

  /// Целых дней между полуночами (по календарю, без учёта перевода часов).
  static int _daysBetween(DateTime from, DateTime to) => DateTime.utc(
    to.year,
    to.month,
    to.day,
  ).difference(DateTime.utc(from.year, from.month, from.day)).inDays;

  @override
  List<Object?> get props => <Object?>[type, start, end];

  @override
  String toString() => 'PeriodRange(${type.name}, $start – $end)';
}
