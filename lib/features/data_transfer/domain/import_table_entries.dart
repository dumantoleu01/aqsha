import 'package:flutter/material.dart' show Icons;
import 'package:injectable/injectable.dart';

import '../../../core/enums.dart';
import '../../categories/domain/categories_repository.dart';
import '../../transactions/domain/transactions_repository.dart';
import 'table_import_plan.dart';
import 'table_import_preview.dart';

/// Записывает предпросмотр: сначала нужные новые категории (значок и цвет
/// по умолчанию), потом операции с `importHash` строки. Источник — как у
/// выписки ([TransactionSource.import]). Возвращает число записанных.
@lazySingleton
class ImportTableEntries {
  ImportTableEntries(this._transactions, this._categories);

  final TransactionsRepository _transactions;
  final CategoriesRepository _categories;

  /// Цвет новой категории — серый «Другое».
  static const int newCategoryColor = 0xFF607D8B;

  Future<int> call(TableImportPreview preview) async {
    final Map<int, int> created = <int, int>{};
    for (final int i in preview.usedNewCategories) {
      final NewTableCategory c = preview.plan.newCategories[i];
      created[i] = await _categories.createCategory(
        nameKk: c.name,
        nameRu: c.name,
        type: c.type,
        iconCodePoint: Icons.category.codePoint,
        colorValue: newCategoryColor,
      );
    }
    final List<TableImportEntry> entries = preview.toImport;
    for (final TableImportEntry e in entries) {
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
