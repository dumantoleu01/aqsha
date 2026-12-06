import 'package:injectable/injectable.dart';

import '../../accounts/domain/account.dart';
import '../../accounts/domain/accounts_repository.dart';
import '../../categories/domain/categories_repository.dart';
import '../../categories/domain/category.dart';
import 'table_columns.dart';
import 'table_import_plan.dart';
import 'table_import_preview.dart';
import 'table_import_store.dart';
import 'table_rows.dart';
import 'workbook_extras.dart';
import 'import_table.dart';
import 'find_table_duplicates.dart';

/// Предпросмотр импорта: строки по сопоставлению колонок, счета и
/// категории Aqsha (с архивными) и — из своей книги — те, что будут
/// созданы (временные номера), дубли.
@lazySingleton
class PreviewTableImport {
  PreviewTableImport(this._accounts, this._categories, this._duplicates);

  final AccountsRepository _accounts;
  final CategoriesRepository _categories;
  final FindTableDuplicates _duplicates;

  Future<TableImportPreview> call({
    required ImportTable table,
    required List<TableField> fields,
    required int defaultAccountId,
    WorkbookExtras? extras,
  }) async {
    final List<Account> existingAccounts = <Account>[
      ...await _accounts.watchAccounts().first,
      ...await _accounts.watchArchivedAccounts().first,
    ];
    final List<Category> existingCategories = <Category>[
      ...await _categories.watchCategories().first,
      ...await _categories.watchArchivedCategories().first,
    ];
    final List<PlannedAccount> newAccounts =
        extras?.missingAccounts(existingAccounts) ?? const <PlannedAccount>[];
    final List<PlannedCategory> newCategories =
        extras?.missingCategories(existingCategories) ??
        const <PlannedCategory>[];
    final List<Account> accounts = <Account>[
      ...existingAccounts,
      ...newAccounts.map(plannedAccountRow),
    ];
    final List<Category> categories = <Category>[
      ...existingCategories,
      ...newCategories.map(plannedCategoryRow),
    ];
    final TableImportPlan plan = planTableImport(
      reading: readTableRows(table.rows, fields),
      accounts: accounts,
      categories: categories,
      defaultAccountId: defaultAccountId,
    );
    return TableImportPreview(
      plan: plan,
      duplicates: await _duplicates(plan.entries),
      plannedAccounts: newAccounts,
      plannedCategories: newCategories,
      meta: extras?.meta,
    );
  }
}
