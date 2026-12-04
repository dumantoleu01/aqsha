import 'package:injectable/injectable.dart';

import '../../accounts/domain/account.dart';
import '../../accounts/domain/accounts_repository.dart';
import '../../categories/domain/categories_repository.dart';
import '../../categories/domain/category.dart';
import 'csv_columns.dart';
import 'csv_import_plan.dart';
import 'csv_import_preview.dart';
import 'csv_rows.dart';
import 'csv_table.dart';
import 'find_csv_duplicates.dart';

/// Предпросмотр импорта CSV: строки по сопоставлению колонок, счета и
/// категории Aqsha (с архивными), дубли.
@lazySingleton
class PreviewCsvImport {
  PreviewCsvImport(this._accounts, this._categories, this._duplicates);

  final AccountsRepository _accounts;
  final CategoriesRepository _categories;
  final FindCsvDuplicates _duplicates;

  Future<CsvImportPreview> call({
    required CsvTable table,
    required List<CsvField> fields,
    required int defaultAccountId,
  }) async {
    final List<Account> accounts = <Account>[
      ...await _accounts.watchAccounts().first,
      ...await _accounts.watchArchivedAccounts().first,
    ];
    final List<Category> categories = <Category>[
      ...await _categories.watchCategories().first,
      ...await _categories.watchArchivedCategories().first,
    ];
    final CsvImportPlan plan = planCsvImport(
      reading: readCsvRows(table.rows, fields),
      accounts: accounts,
      categories: categories,
      defaultAccountId: defaultAccountId,
    );
    return CsvImportPreview(
      plan: plan,
      duplicates: await _duplicates(plan.entries),
    );
  }
}
