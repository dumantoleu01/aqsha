import 'package:flutter/material.dart' show Icons;
import 'package:injectable/injectable.dart';

import 'table_import_plan.dart';
import 'table_import_preview.dart';
import 'table_import_store.dart';

/// Записывает предпросмотр одной транзакцией базы: новые счета и категории
/// со своего листа, категории только по имени (значок и цвет по
/// умолчанию), потом операции с `importHash` строки и источником
/// «Выписка». Возвращает число записанных операций.
@lazySingleton
class ImportTableEntries {
  ImportTableEntries(this._store);

  final TableImportStore _store;

  /// Цвет новой категории — серый «Другое».
  static const int newCategoryColor = 0xFF607D8B;

  /// Временные номера категорий «по имени» — далеко от номеров категорий
  /// со своего листа (`-1, -2…`).
  static int _nameTempId(int index) => -1000000 - index;

  Future<int> call(TableImportPreview preview) {
    final List<NewTableCategory> named = preview.plan.newCategories;
    return _store.save(
      TableImportBatch(
        accounts: preview.plannedAccounts,
        categories: <PlannedCategory>[
          ...preview.plannedCategories,
          for (final int i in preview.usedNewCategories)
            PlannedCategory(
              tempId: _nameTempId(i),
              nameKk: named[i].name,
              nameRu: named[i].name,
              type: named[i].type,
              iconCodePoint: Icons.category.codePoint,
              colorValue: newCategoryColor,
            ),
        ],
        entries: <TableImportEntry>[
          for (final TableImportEntry e in preview.toImport)
            e.newCategory == null
                ? e
                : e.copyWith(categoryId: _nameTempId(e.newCategory!)),
        ],
      ),
    );
  }
}
