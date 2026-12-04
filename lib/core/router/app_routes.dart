import '../calendar/calendar_month.dart';

/// Пути экранов записей — для `context.push` из любых вкладок.
abstract final class AppRoutes {
  static const String newEntry = '/transactions/new';
  static const String search = '/transactions/search';

  /// Правка записи [id].
  static String entry(int id) => '/transactions/$id';

  /// Календарь месяца [month] (`?month=2026-12`).
  static String calendar(CalendarMonth month) =>
      '/transactions/calendar?month=$month';
}
