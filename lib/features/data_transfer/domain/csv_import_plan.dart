import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums.dart';
import '../../accounts/domain/account.dart';
import '../../categories/domain/category.dart';
import 'csv_entry_draft.dart';
import 'csv_rows.dart';

part 'csv_import_plan.freezed.dart';

/// Категория, которой нет в Aqsha: создаётся при импорте (значок и цвет —
/// по умолчанию, имя одинаковое на обоих языках).
@freezed
abstract class NewCsvCategory with _$NewCsvCategory {
  const factory NewCsvCategory({
    required String name,
    required EntryType type,
  }) = _NewCsvCategory;
}

/// Операция к импорту: черновик со счётом и категорией из Aqsha.
@freezed
abstract class CsvImportEntry with _$CsvImportEntry {
  const factory CsvImportEntry({
    required CsvEntryDraft draft,
    required int accountId,
    int? transferAccountId,
    int? categoryId,

    /// Индекс в [CsvImportPlan.newCategories], если категорию создаём.
    int? newCategory,
  }) = _CsvImportEntry;
}

/// Что получится из файла: операции, новые категории и пропуски.
@freezed
abstract class CsvImportPlan with _$CsvImportPlan {
  const factory CsvImportPlan({
    required List<CsvImportEntry> entries,
    required List<NewCsvCategory> newCategories,
    required Map<CsvSkipReason, int> skipped,
  }) = _CsvImportPlan;
}

/// Сопоставляет черновики [reading] с Aqsha. Категория — по имени (kk или
/// ru, без регистра и пробелов по краям) своего типа, активная раньше
/// архивной; нет — новая, одна на имя и тип. Счёт — по имени, иначе
/// [defaultAccountId]. Перевод — без категории; счёт получателя должен
/// найтись и отличаться от счёта списания, иначе строка пропускается.
CsvImportPlan planCsvImport({
  required CsvRowsReading reading,
  required List<Account> accounts,
  required List<Category> categories,
  required int defaultAccountId,
}) {
  final Map<CsvSkipReason, int> skipped = <CsvSkipReason, int>{
    ...reading.skipped,
  };
  final List<NewCsvCategory> created = <NewCsvCategory>[];
  final List<CsvImportEntry> entries = <CsvImportEntry>[];
  for (final CsvEntryDraft d in reading.drafts) {
    final int accountId = _account(accounts, d.account) ?? defaultAccountId;
    if (d.type == EntryType.transfer) {
      final int? to = _account(accounts, d.transferAccount);
      if (to == null || to == accountId) {
        skipped[CsvSkipReason.noTransferAccount] =
            (skipped[CsvSkipReason.noTransferAccount] ?? 0) + 1;
        continue;
      }
      entries.add(
        CsvImportEntry(draft: d, accountId: accountId, transferAccountId: to),
      );
      continue;
    }
    final int? categoryId = _category(categories, d.category, d.type);
    entries.add(
      CsvImportEntry(
        draft: d,
        accountId: accountId,
        categoryId: categoryId,
        newCategory: categoryId == null ? _newCategory(created, d) : null,
      ),
    );
  }
  return CsvImportPlan(
    entries: entries,
    newCategories: created,
    skipped: skipped,
  );
}

int? _account(List<Account> accounts, String? name) {
  final String key = normalizeCsvName(name);
  if (key.isEmpty) return null;
  final Iterable<Account> found = accounts.where(
    (Account a) => normalizeCsvName(a.name) == key,
  );
  if (found.isEmpty) return null;
  return found
      .firstWhere((Account a) => !a.isArchived, orElse: () => found.first)
      .id;
}

int? _category(List<Category> categories, String? name, EntryType type) {
  final String key = normalizeCsvName(name);
  if (key.isEmpty) return null;
  final Iterable<Category> found = categories.where(
    (Category c) =>
        c.type == type &&
        (normalizeCsvName(c.nameKk) == key ||
            normalizeCsvName(c.nameRu) == key),
  );
  if (found.isEmpty) return null;
  return found
      .firstWhere((Category c) => !c.isArchived, orElse: () => found.first)
      .id;
}

/// Индекс новой категории черновика [d]; без имени категории — `null`.
int? _newCategory(List<NewCsvCategory> created, CsvEntryDraft d) {
  final String key = normalizeCsvName(d.category);
  if (key.isEmpty) return null;
  final int existing = created.indexWhere(
    (NewCsvCategory c) => c.type == d.type && normalizeCsvName(c.name) == key,
  );
  if (existing >= 0) return existing;
  created.add(NewCsvCategory(name: d.category!.trim(), type: d.type));
  return created.length - 1;
}
