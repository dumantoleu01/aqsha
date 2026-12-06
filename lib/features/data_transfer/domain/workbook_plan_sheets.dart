import '../../../core/enums.dart';
import '../../../core/xlsx/xlsx_book.dart';
import '../../accounts/domain/account.dart';
import '../../budgets/domain/budget_progress.dart';
import '../../categories/domain/category.dart';
import '../../payments/domain/recurring_payment.dart';
import 'workbook_labels.dart';
import 'workbook_sheets.dart';

/// Лист «Бюджеты»: общий бюджет месяца первым, дальше по имени категории.
XlsxSheet budgetsSheet(List<BudgetProgress> budgets, WorkbookLabels l) {
  String category(BudgetProgress b) => b.isOverall
      ? l.overallBudget
      : (l.languageCode == 'kk' ? b.categoryNameKk : b.categoryNameRu) ?? '';
  final List<BudgetProgress> sorted = <BudgetProgress>[...budgets]
    ..sort((BudgetProgress a, BudgetProgress b) {
      if (a.isOverall != b.isOverall) return a.isOverall ? -1 : 1;
      return category(a).compareTo(category(b));
    });
  return XlsxSheet(
    name: l.sheets[WorkbookSheet.budgets]!,
    header: true,
    rows: <List<XlsxCell?>>[
      workbookHeader(BudgetColumn.values, l.budgetHeaders),
      for (final BudgetProgress b in sorted)
        <XlsxCell?>[
          XlsxText(category(b)),
          XlsxText(l.budgetPeriods[b.period]!),
          XlsxNumber(b.limitMinor / 100, money: true),
        ],
    ],
  );
}

/// Лист «Платежи»: активные, потом архивные, по имени. Счёт и категория —
/// именами из [accounts] и [categories].
XlsxSheet paymentsSheet(
  List<RecurringPayment> payments,
  List<Account> accounts,
  List<Category> categories,
  WorkbookLabels l,
) {
  final Map<int, String> accountNames = <int, String>{
    for (final Account a in accounts) a.id: a.name,
  };
  final Map<int, String> categoryNames = <int, String>{
    for (final Category c in categories) c.id: c.localizedName(l.languageCode),
  };
  final List<RecurringPayment> sorted = <RecurringPayment>[...payments]
    ..sort((RecurringPayment a, RecurringPayment b) {
      if (a.isArchived != b.isArchived) return a.isArchived ? 1 : -1;
      return a.name.compareTo(b.name);
    });
  return XlsxSheet(
    name: l.sheets[WorkbookSheet.payments]!,
    header: true,
    rows: <List<XlsxCell?>>[
      workbookHeader(PaymentColumn.values, l.paymentHeaders),
      for (final RecurringPayment p in sorted)
        _payment(p, accountNames, categoryNames, l),
    ],
  );
}

List<XlsxCell?> _payment(
  RecurringPayment p,
  Map<int, String> accounts,
  Map<int, String> categories,
  WorkbookLabels l,
) {
  final Map<PaymentColumn, XlsxCell?> cells = <PaymentColumn, XlsxCell?>{
    PaymentColumn.name: XlsxText(p.name),
    PaymentColumn.kind: XlsxText(l.paymentKinds[p.kind]!),
    PaymentColumn.amount: XlsxNumber(p.amountMinor / 100, money: true),
    PaymentColumn.account: _text(accounts[p.accountId]),
    PaymentColumn.category: _text(categories[p.categoryId]),
    PaymentColumn.frequency: XlsxText(l.frequencies[p.schedule.frequency]!),
    PaymentColumn.day: XlsxNumber(p.schedule.day),
    PaymentColumn.month: p.schedule.frequency == PaymentFrequency.yearly
        ? XlsxNumber(p.schedule.month)
        : null,
    PaymentColumn.start: XlsxDate(p.startDate),
    PaymentColumn.totalCount: p.totalCount == null
        ? null
        : XlsxNumber(p.totalCount!),
    PaymentColumn.paidBefore: XlsxNumber(p.paidBeforeCount),
    PaymentColumn.reminder: XlsxText(l.reminders[p.reminder]!),
    PaymentColumn.archived: XlsxText(p.isArchived ? l.yes : l.no),
  };
  return <XlsxCell?>[
    for (final PaymentColumn c in PaymentColumn.values) cells[c],
  ];
}

XlsxText? _text(String? s) => s == null || s.isEmpty ? null : XlsxText(s);
