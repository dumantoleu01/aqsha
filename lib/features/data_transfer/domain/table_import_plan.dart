import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums.dart';
import '../../accounts/domain/account.dart';
import '../../categories/domain/category.dart';
import 'table_entry_draft.dart';
import 'table_rows.dart';

part 'table_import_plan.freezed.dart';

/// Категория, которой нет в Aqsha: создаётся при импорте (значок и цвет —
/// по умолчанию, имя одинаковое на обоих языках).
@freezed
abstract class NewTableCategory with _$NewTableCategory {
  const factory NewTableCategory({
    required String name,
    required EntryType type,
  }) = _NewTableCategory;
}

/// Операция к импорту: черновик со счётом и категорией из Aqsha.
@freezed
abstract class TableImportEntry with _$TableImportEntry {
  const factory TableImportEntry({
    required TableEntryDraft draft,
    required int accountId,
    int? transferAccountId,
    int? categoryId,

    /// Индекс в [TableImportPlan.newCategories], если категорию создаём.
    int? newCategory,
  }) = _TableImportEntry;
}

/// Что получится из файла: операции, новые категории и пропуски.
@freezed
abstract class TableImportPlan with _$TableImportPlan {
  const factory TableImportPlan({
    required List<TableImportEntry> entries,
    required List<NewTableCategory> newCategories,
    required Map<TableSkipReason, int> skipped,
  }) = _TableImportPlan;
}

/// Сопоставляет черновики [reading] с Aqsha. Категория — по имени (kk или
/// ru, без регистра и пробелов по краям) своего типа, активная раньше
/// архивной; нет — новая, одна на имя и тип. Счёт — по имени, иначе
/// [defaultAccountId]. Перевод — без категории; счёт получателя должен
/// найтись и отличаться от счёта списания, иначе строка пропускается.
TableImportPlan planTableImport({
  required TableRowsReading reading,
  required List<Account> accounts,
  required List<Category> categories,
  required int defaultAccountId,
}) {
  final Map<TableSkipReason, int> skipped = <TableSkipReason, int>{
    ...reading.skipped,
  };
  final List<NewTableCategory> created = <NewTableCategory>[];
  final List<TableImportEntry> entries = <TableImportEntry>[];
  for (final TableEntryDraft d in reading.drafts) {
    final int accountId = _account(accounts, d.account) ?? defaultAccountId;
    if (d.type == EntryType.transfer) {
      final int? to = _account(accounts, d.transferAccount);
      if (to == null || to == accountId) {
        skipped[TableSkipReason.noTransferAccount] =
            (skipped[TableSkipReason.noTransferAccount] ?? 0) + 1;
        continue;
      }
      entries.add(
        TableImportEntry(draft: d, accountId: accountId, transferAccountId: to),
      );
      continue;
    }
    final int? categoryId = _category(categories, d.category, d.type);
    entries.add(
      TableImportEntry(
        draft: d,
        accountId: accountId,
        categoryId: categoryId,
        newCategory: categoryId == null ? _newCategory(created, d) : null,
      ),
    );
  }
  return TableImportPlan(
    entries: entries,
    newCategories: created,
    skipped: skipped,
  );
}

int? _account(List<Account> accounts, String? name) {
  final String key = normalizeImportName(name);
  if (key.isEmpty) return null;
  final Iterable<Account> found = accounts.where(
    (Account a) => normalizeImportName(a.name) == key,
  );
  if (found.isEmpty) return null;
  return found
      .firstWhere((Account a) => !a.isArchived, orElse: () => found.first)
      .id;
}

int? _category(List<Category> categories, String? name, EntryType type) {
  final String key = normalizeImportName(name);
  if (key.isEmpty) return null;
  final Iterable<Category> found = categories.where(
    (Category c) =>
        c.type == type &&
        (normalizeImportName(c.nameKk) == key ||
            normalizeImportName(c.nameRu) == key),
  );
  if (found.isEmpty) return null;
  return found
      .firstWhere((Category c) => !c.isArchived, orElse: () => found.first)
      .id;
}

/// Индекс новой категории черновика [d]; без имени категории — `null`.
int? _newCategory(List<NewTableCategory> created, TableEntryDraft d) {
  final String key = normalizeImportName(d.category);
  if (key.isEmpty) return null;
  final int existing = created.indexWhere(
    (NewTableCategory c) =>
        c.type == d.type && normalizeImportName(c.name) == key,
  );
  if (existing >= 0) return existing;
  created.add(NewTableCategory(name: d.category!.trim(), type: d.type));
  return created.length - 1;
}
