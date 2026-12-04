import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Заголовок дня для группировки: «Сегодня» / «Вчера» / дата.
String formatDayHeader(
  DateTime date, {
  required String today,
  required String yesterday,
  String locale = 'ru',
  DateTime? now,
}) {
  final DateTime current = DateUtils.dateOnly(now ?? DateTime.now());
  final DateTime day = DateUtils.dateOnly(date);
  if (day == current) return today;
  if (day == DateUtils.addDaysToDate(current, -1)) return yesterday;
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

/// Число и месяц: «17 декабря» — заголовок дня внутри месяца.
String dayAndMonth(DateTime date, String locale) =>
    DateFormat.MMMMd(locale).format(date);

/// День недели коротко: «чт».
String weekdayShort(DateTime date, String locale) =>
    DateFormat.E(locale).format(date).toLowerCase();

/// Месяц коротко для сетки месяцев: «Янв», «Май».
String shortMonthName(DateTime date, String locale) {
  final String name = DateFormat.LLL(locale).format(date);
  return _capitalized(
    name.endsWith('.') ? name.substring(0, name.length - 1) : name,
  );
}

/// День недели, число и месяц: «пятница, 4 декабря».
String weekdayDate(DateTime date, String locale) =>
    DateFormat.MMMMEEEEd(locale).format(date);

/// Дни с [first] по [last] включительно: «3 декабря», «1–17 декабря»,
/// «28 нояб. – 4 дек.»; не в год [today] — с годом, через границу года —
/// обе даты с годом.
String dayRangeText(
  DateTime first,
  DateTime last,
  String locale, {
  required DateTime today,
}) {
  if (first.year != last.year) {
    final DateFormat f = DateFormat.yMMMd(locale);
    return '${f.format(first)} – ${f.format(last)}';
  }
  final String year = first.year == today.year ? '' : ' ${first.year}';
  if (DateUtils.isSameDay(first, last)) {
    return '${DateFormat.MMMMd(locale).format(last)}$year';
  }
  if (first.month == last.month) {
    return '${first.day}–${DateFormat.MMMMd(locale).format(last)}$year';
  }
  return '${shortDayRange(first, last, locale)}$year';
}

/// Дни коротко: «23–29 нояб.» в одном месяце, иначе «28 сент. – 4 окт.».
String shortDayRange(DateTime first, DateTime last, String locale) {
  final DateFormat f = DateFormat.MMMd(locale);
  return first.month == last.month
      ? '${first.day}–${f.format(last)}'
      : '${f.format(first)} – ${f.format(last)}';
}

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
