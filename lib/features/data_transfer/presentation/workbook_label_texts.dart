import 'dart:ui' show Locale;

import '../../../core/enums.dart';
import '../../../core/ui/enum_labels.dart';
import '../../../l10n/app_localizations.dart';
import '../../payments/presentation/payment_labels.dart';
import '../domain/workbook_labels.dart';
import 'table_labels.dart';

/// Подписи книги Excel на языке [languageCode] — из ARB.
WorkbookLabels workbookLabels(
  AppLocalizations l,
  String languageCode,
) => WorkbookLabels(
  operations: tableExportLabels(l, languageCode),
  sheets: <WorkbookSheet, String>{
    WorkbookSheet.operations: l.xlsxSheetOperations,
    WorkbookSheet.accounts: l.xlsxSheetAccounts,
    WorkbookSheet.categories: l.xlsxSheetCategories,
    WorkbookSheet.budgets: l.xlsxSheetBudgets,
    WorkbookSheet.payments: l.xlsxSheetPayments,
  },
  accountHeaders: <AccountColumn, String>{
    AccountColumn.name: l.xlsxName,
    AccountColumn.type: l.csvType,
    AccountColumn.currency: l.csvCurrency,
    AccountColumn.initialBalance: l.xlsxInitialBalance,
    AccountColumn.balance: l.xlsxBalance,
    AccountColumn.archived: l.xlsxArchived,
  },
  categoryHeaders: <CategoryColumn, String>{
    CategoryColumn.nameKk: l.xlsxNameKk,
    CategoryColumn.nameRu: l.xlsxNameRu,
    CategoryColumn.type: l.csvType,
    CategoryColumn.icon: l.xlsxIcon,
    CategoryColumn.color: l.xlsxColor,
    CategoryColumn.archived: l.xlsxArchived,
  },
  budgetHeaders: <BudgetColumn, String>{
    BudgetColumn.category: l.csvCategory,
    BudgetColumn.period: l.xlsxPeriod,
    BudgetColumn.limit: l.xlsxLimit,
  },
  paymentHeaders: _paymentHeaders(l),
  accountTypes: <AccountType, String>{
    for (final AccountType t in AccountType.values) t: accountTypeLabel(l, t),
  },
  budgetPeriods: <BudgetPeriod, String>{
    for (final BudgetPeriod p in BudgetPeriod.values)
      p: budgetPeriodLabel(l, p),
  },
  paymentKinds: <PaymentKind, String>{
    for (final PaymentKind k in PaymentKind.values) k: paymentKindLabel(l, k),
  },
  frequencies: <PaymentFrequency, String>{
    PaymentFrequency.monthly: l.payFrequencyMonthly,
    PaymentFrequency.weekly: l.payFrequencyWeekly,
    PaymentFrequency.yearly: l.payFrequencyYearly,
  },
  reminders: <PaymentReminder, String>{
    for (final PaymentReminder r in PaymentReminder.values)
      r: reminderLabel(l, r),
  },
  yes: l.xlsxYes,
  no: l.xlsxNo,
  overallBudget: l.xlsxOverallBudget,
);

/// Подписи книги на языке [languageCode] без `BuildContext` — для чтения
/// файла, выгруженного на другом языке.
WorkbookLabels workbookLabelsFor(String languageCode) => workbookLabels(
  lookupAppLocalizations(Locale(languageCode == 'kk' ? 'kk' : 'ru')),
  languageCode == 'kk' ? 'kk' : 'ru',
);

/// Имя листа «Операции» на ru и kk — его импорт ищет в книге первым.
List<String> operationSheetNames() => <String>[
  for (final String code in <String>['ru', 'kk'])
    workbookLabelsFor(code).sheets[WorkbookSheet.operations]!,
];

Map<PaymentColumn, String> _paymentHeaders(AppLocalizations l) =>
    <PaymentColumn, String>{
      PaymentColumn.name: l.xlsxName,
      PaymentColumn.kind: l.payKind,
      PaymentColumn.amount: l.csvAmount,
      PaymentColumn.account: l.csvAccount,
      PaymentColumn.category: l.csvCategory,
      PaymentColumn.frequency: l.xlsxFrequency,
      PaymentColumn.day: l.xlsxDay,
      PaymentColumn.month: l.xlsxMonth,
      PaymentColumn.start: l.xlsxStart,
      PaymentColumn.totalCount: l.xlsxTotalCount,
      PaymentColumn.paidBefore: l.xlsxPaidBefore,
      PaymentColumn.reminder: l.xlsxReminder,
      PaymentColumn.archived: l.xlsxArchived,
    };
