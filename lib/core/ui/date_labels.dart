import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Заголовок дня для группировки: «Сегодня» / «Вчера» / дата.
String formatDayHeader(
  DateTime date, {
  required String today,
  required String yesterday,
  String locale = 'ru',
}) {
  final DateTime now = DateUtils.dateOnly(DateTime.now());
  final DateTime day = DateUtils.dateOnly(date);
  if (day == now) return today;
  if (day == now.subtract(const Duration(days: 1))) return yesterday;
  return formatFullDate(date, locale);
}

/// Полная дата с откатом на русскую локаль, если данных по локали нет.
String formatFullDate(DateTime date, String locale) {
  try {
    return DateFormat.yMMMMd(locale).format(date);
  } catch (_) {
    return DateFormat.yMMMMd('ru').format(date);
  }
}

/// Название месяца в именительном падеже, с заглавной: «Декабрь»,
/// «Желтоқсан».
String monthTitle(DateTime date, String locale) =>
    _capitalized(DateFormat.LLLL(locale).format(date));

/// Число и короткий месяц: «1 дек.».
String shortDayMonth(DateTime date, String locale) =>
    DateFormat.MMMd(locale).format(date);

/// День недели, число и месяц: «пятница, 4 декабря».
String weekdayDate(DateTime date, String locale) =>
    DateFormat.MMMMEEEEd(locale).format(date);

/// Короткие дни недели с заглавной («Пн», «Дс»), начиная с
/// [firstDayOfWeekIndex] (0 — воскресенье, как в `MaterialLocalizations`).
List<String> shortWeekdays(String locale, {required int firstDayOfWeekIndex}) {
  final List<String> fromSunday = DateFormat.E(
    locale,
  ).dateSymbols.STANDALONESHORTWEEKDAYS;
  return <String>[
    for (int i = 0; i < 7; i++)
      _capitalized(fromSunday[(firstDayOfWeekIndex + i) % 7]),
  ];
}

String _capitalized(String s) =>
    s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
