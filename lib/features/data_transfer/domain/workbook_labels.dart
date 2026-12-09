import '../../../core/enums.dart';
import 'table_export_labels.dart';

/// Листы книги Excel по порядку: операции — по типу на трёх листах.
enum WorkbookSheet {
  expenses,
  incomes,
  transfers,
  accounts,
  categories,
  budgets,
  payments,
}

/// Лист операций одного типа: расходы, доходы или переводы.
const Map<EntryType, WorkbookSheet> entrySheets = <EntryType, WorkbookSheet>{
  EntryType.expense: WorkbookSheet.expenses,
  EntryType.income: WorkbookSheet.incomes,
  EntryType.transfer: WorkbookSheet.transfers,
};

/// Колонки листа «Счета». Баланс — для сверки, обратно не читается.
/// Колонки листа «Счета». Новые — в конец: старые книги читаются по шапке.
enum AccountColumn {
  name,
  type,
  currency,
  initialBalance,
  balance,
  archived,
  lastDigits,
}

/// Колонки листа «Категории». Значок — код из набора приложения.
enum CategoryColumn { nameKk, nameRu, type, icon, color, archived }

/// Колонки листа «Бюджеты».
enum BudgetColumn { category, period, limit }

/// Колонки листа «Платежи».
enum PaymentColumn {
  name,
  kind,
  amount,
  account,
  category,
  frequency,
  day,
  month,
  start,
  totalCount,
  paidBefore,
  reminder,
  archived,
}

/// Подписи книги на языке интерфейса: имена листов, заголовки колонок,
/// значения перечислений. Операции — те же подписи, что у CSV.
class WorkbookLabels {
  const WorkbookLabels({
    required this.operations,
    required this.sheets,
    required this.accountHeaders,
    required this.categoryHeaders,
    required this.budgetHeaders,
    required this.paymentHeaders,
    required this.accountTypes,
    required this.budgetPeriods,
    required this.paymentKinds,
    required this.frequencies,
    required this.reminders,
    required this.yes,
    required this.no,
    required this.overallBudget,
  });

  final TableExportLabels operations;
  final Map<WorkbookSheet, String> sheets;
  final Map<AccountColumn, String> accountHeaders;
  final Map<CategoryColumn, String> categoryHeaders;
  final Map<BudgetColumn, String> budgetHeaders;
  final Map<PaymentColumn, String> paymentHeaders;
  final Map<AccountType, String> accountTypes;
  final Map<BudgetPeriod, String> budgetPeriods;
  final Map<PaymentKind, String> paymentKinds;
  final Map<PaymentFrequency, String> frequencies;
  final Map<PaymentReminder, String> reminders;

  /// «да» и «нет» — в колонке «В архиве».
  final String yes;
  final String no;

  /// Категория общего бюджета месяца (у него категории нет).
  final String overallBudget;

  String get languageCode => operations.languageCode;

  /// Тип категории — как тип операции: «Расход», «Доход».
  Map<EntryType, String> get entryTypes => operations.types;
}
