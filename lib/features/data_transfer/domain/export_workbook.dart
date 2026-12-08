import 'dart:isolate';
import 'dart:typed_data';

import 'package:injectable/injectable.dart';

import '../../../core/enums.dart';
import '../../../core/xlsx/xlsx_book.dart';
import '../../../core/xlsx/xlsx_writer.dart';
import '../../accounts/domain/account.dart';
import '../../accounts/domain/accounts_repository.dart';
import '../../budgets/domain/budget_progress.dart';
import '../../budgets/domain/budgets_repository.dart';
import '../../categories/domain/categories_repository.dart';
import '../../categories/domain/category.dart';
import '../../payments/domain/payments_repository.dart';
import '../../payments/domain/recurring_payment.dart';
import '../../transactions/domain/transaction_list_item.dart';
import '../../transactions/domain/transactions_repository.dart';
import 'table_export_file.dart';
import 'table_export_period.dart';
import 'workbook_labels.dart';
import 'workbook_meta.dart';
import 'workbook_plan_sheets.dart';
import 'workbook_sheets.dart';

/// Собирает байты книги; в приложении — в изоляте, в тестах — сразу.
typedef XlsxEncode = Future<Uint8List> Function(XlsxBook book);

Future<Uint8List> encodeXlsxInIsolate(XlsxBook book) =>
    Isolate.run(() => encodeXlsx(book));

/// Книга Excel: операции периода (расходы, доходы и переводы — отдельными
/// листами) и все счета, категории, бюджеты и платежи (с архивными) +
/// скрытый служебный лист.
@lazySingleton
class ExportWorkbook {
  ExportWorkbook(
    this._transactions,
    this._accounts,
    this._categories,
    this._budgets,
    this._payments, {
    @ignoreParam XlsxEncode? encode,
    @ignoreParam DateTime Function()? clock,
  }) : _encode = encode ?? encodeXlsxInIsolate,
       _clock = clock ?? DateTime.now;

  final TransactionsRepository _transactions;
  final AccountsRepository _accounts;
  final CategoriesRepository _categories;
  final BudgetsRepository _budgets;
  final PaymentsRepository _payments;
  final XlsxEncode _encode;
  final DateTime Function() _clock;

  Future<TableExportFile> call(
    TableExportRange range,
    WorkbookLabels labels,
  ) async {
    final List<TransactionListItem> items = await _transactions
        .watchTransactionsBetween(range.start, range.end)
        .first;
    final List<Account> accounts = <Account>[
      ...await _accounts.watchAccounts().first,
      ...await _accounts.watchArchivedAccounts().first,
    ];
    final List<Category> categories = <Category>[
      ...await _categories.watchCategories().first,
      ...await _categories.watchArchivedCategories().first,
    ];
    final List<BudgetProgress> budgets = await _budgets.watchBudgets().first;
    final List<RecurringPayment> payments = <RecurringPayment>[
      ...await _payments.watchPayments().first,
      ...await _payments.watchArchivedPayments().first,
    ];
    final XlsxBook book = XlsxBook(<XlsxSheet>[
      for (final EntryType type in entrySheets.keys)
        entrySheet(type, items, labels),
      accountsSheet(accounts, labels),
      categoriesSheet(categories, labels),
      budgetsSheet(budgets, labels),
      paymentsSheet(payments, accounts, categories, labels),
      workbookMetaSheet(_meta(range, labels.languageCode)),
    ]);
    return TableExportFile(
      fileName: '${range.baseName}.xlsx',
      bytes: await _encode(book),
      count: items.length,
    );
  }

  WorkbookMeta _meta(TableExportRange range, String languageCode) {
    final bool all = range.period == TableExportPeriod.allTime;
    final DateTime last = range.end.subtract(const Duration(days: 1));
    return WorkbookMeta(
      version: workbookFormatVersion,
      languageCode: languageCode,
      period: range.period,
      from: all ? null : range.start,
      to: all ? null : DateTime(last.year, last.month, last.day),
      exportedAt: _clock(),
    );
  }
}
