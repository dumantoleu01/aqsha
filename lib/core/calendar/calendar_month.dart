import 'package:equatable/equatable.dart';

/// Месяц календаря — год и номер месяца (1…12), без дня и времени.
/// Ключ месяца в «Операциях», календаре и выборе месяца.
class CalendarMonth extends Equatable {
  const CalendarMonth(this.year, this.month);

  /// Месяц, в котором лежит [date].
  factory CalendarMonth.of(DateTime date) =>
      CalendarMonth(date.year, date.month);

  /// Месяц из текста `2026-12` (как [toString]); не разобрать — `null`.
  static CalendarMonth? tryParse(String? text) {
    final List<String> parts = (text ?? '').split('-');
    if (parts.length != 2) return null;
    final int? year = int.tryParse(parts.first);
    final int? month = int.tryParse(parts.last);
    if (year == null || month == null || month < 1 || month > 12) return null;
    return CalendarMonth(year, month);
  }

  final int year;

  /// 1 — январь … 12 — декабрь.
  final int month;

  /// Полночь 1-го числа.
  DateTime get start => DateTime(year, month);

  /// Полночь 1-го числа следующего месяца (не входит в месяц).
  DateTime get end => DateTime(year, month + 1);

  int get daysInMonth => DateTime(year, month + 1, 0).day;

  CalendarMonth get next => plus(1);

  CalendarMonth get previous => plus(-1);

  /// Месяц через [months] месяцев (отрицательное — назад).
  CalendarMonth plus(int months) =>
      CalendarMonth.of(DateTime(year, month + months));

  /// Сколько месяцев от этого до [other] (назад — отрицательное).
  int monthsUntil(CalendarMonth other) => other._index - _index;

  bool isAfter(CalendarMonth other) => _index > other._index;

  /// Полночь дня [day] этого месяца (с 1).
  DateTime day(int day) => DateTime(year, month, day);

  bool contains(DateTime date) => date.year == year && date.month == month;

  /// Сколько клеток перед 1-м числом в сетке с понедельника (0…6).
  int get firstWeekdayOffset => (start.weekday - DateTime.monday) % 7;

  int get _index => year * 12 + month - 1;

  @override
  List<Object?> get props => <Object?>[year, month];

  @override
  String toString() => '$year-${month.toString().padLeft(2, '0')}';
}
