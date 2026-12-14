import '../calendar/calendar_month.dart';
import 'reports_tab.dart';

/// Пути экранов — для `context.push` и `context.go` из любых вкладок.
abstract final class AppRoutes {
  static const String newEntry = '/transactions/new';
  static const String search = '/transactions/search';

  /// Вкладка «Отчёты» (Графики · Статистика · Бюджеты).
  static const String reports = '/reports';

  /// Новый бюджет категории.
  static const String newBudget = '/reports/budgets/new';

  /// Общий бюджет месяца: задать, поменять или убрать.
  static const String overallBudget = '/reports/budgets/overall';

  /// Обязательные платежи (D1) и новый платёж.
  static const String payments = '/payments';
  static const String newPayment = '/payments/new';

  /// «Настройки → Данные»: экспорт и импорт CSV, резервная копия.
  static const String data = '/settings/data';

  /// Импорт PDF-выписки банка; `extra` — уже выбранный PDF (`Uint8List`).
  static const String statementImport = '/settings/import';
  static const String tableImport = '/settings/data/import';
  static const String backup = '/settings/data/backup';

  /// «Настройки → Обратная связь».
  static const String feedback = '/settings/feedback';

  /// Правка платежа [id].
  static String payment(int id) => '/payments/$id';

  /// Правка записи [id].
  static String entry(int id) => '/transactions/$id';

  /// Календарь месяца [month] (`?month=2026-12`) по счетам [accounts]
  /// (`&accounts=2,5`; пусто — все).
  static String calendar(
    CalendarMonth month, {
    Set<int> accounts = const <int>{},
  }) =>
      '/transactions/calendar?month=$month'
      '${accounts.isEmpty ? '' : '&accounts=${accounts.join(',')}'}';

  /// «Операции» на месяце [month] (`?month=2026-05`); открывать — с
  /// [LedgerMonthRequest] в `extra`.
  static String ledgerMonth(CalendarMonth month) =>
      '/transactions?month=$month';

  /// «Отчёты» на сегменте [tab].
  static String reportsAt(ReportsTab tab) => '$reports?tab=${tab.name}';
}

/// Просьба открыть «Операции» на месяце [month] — `extra` перехода. У
/// каждого перехода свой объект, поэтому повторный тап по тому же месяцу
/// снова его открывает, даже если в «Операциях» уже листали.
final class LedgerMonthRequest {
  LedgerMonthRequest(this.month);

  final CalendarMonth month;
}
