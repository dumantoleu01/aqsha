import 'package:flutter/material.dart' show Icons;
import 'package:injectable/injectable.dart';

import '../../../core/enums.dart';
import '../../categories/domain/categories_repository.dart';
import '../../transactions/domain/transactions_repository.dart';
import 'csv_import_plan.dart';
import 'csv_import_preview.dart';

/// Записывает предпросмотр: сначала нужные новые категории (значок и цвет
/// по умолчанию), потом операции с `importHash` строки. Источник — как у
/// выписки ([TransactionSource.import]). Возвращает число записанных.
@lazySingleton
class ImportCsvEntries {
  ImportCsvEntries(this._transactions, this._categories);

  final TransactionsRepository _transactions;
  final CategoriesRepository _categories;

  /// Цвет новой категории — серый «Другое».
  static const int newCategoryColor = 0xFF607D8B;

  Future<int> call(CsvImportPreview preview) async {
    final Map<int, int> created = <int, int>{};
    for (final int i in preview.usedNewCategories) {
      final NewCsvCategory c = preview.plan.newCategories[i];
      created[i] = await _categories.createCategory(
        nameKk: c.name,
        nameRu: c.name,
        type: c.type,
        iconCodePoint: Icons.category.codePoint,
        colorValue: newCategoryColor,
      );
    }
    final List<CsvImportEntry> entries = preview.toImport;
    for (final CsvImportEntry e in entries) {
      await _transactions.createTransaction(
        accountId: e.accountId,
        categoryId: e.categoryId ?? created[e.newCategory],
        amountMinor: e.draft.amountMinor,
        type: e.draft.type,
        date: e.draft.date,
        note: e.draft.note,
        merchant: e.draft.merchant,
        importHash: e.draft.importHash,
        source: TransactionSource.import,
        transferAccountId: e.transferAccountId,
      );
    }
    return entries.length;
  }
}
