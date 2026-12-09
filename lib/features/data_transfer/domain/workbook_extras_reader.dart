import '../../../core/enums.dart';
import '../../../core/xlsx/xlsx_book.dart';
import '../../accounts/domain/account.dart';
import 'cell_parsers.dart';
import 'table_entry_draft.dart';
import 'table_import_store.dart';
import 'workbook_extras.dart';
import 'workbook_labels.dart';
import 'workbook_meta.dart';
import 'xlsx_import_table.dart';

/// Своя книга Aqsha (есть служебный лист) → счета, категории и служебный
/// лист; чужая книга или CSV — `null`. [labelsFor] — подписи на языке
/// книги.
WorkbookExtras? readOwnWorkbook(
  XlsxBook? book,
  WorkbookLabels Function(String languageCode) labelsFor, {
  required Set<int> knownIcons,
}) {
  if (book == null) return null;
  final WorkbookMeta? meta = readWorkbookMeta(book);
  if (meta == null) return null;
  return readWorkbookExtras(
    book,
    meta,
    labelsFor(meta.languageCode),
    knownIcons: knownIcons,
  );
}

/// Счета и категории книги Aqsha по подписям [l] (язык — из служебного
/// листа). Колонки ищутся по шапке (см. `_columns`). Строки без
/// имени или с непонятным типом категории пропускаются; имя счёта — до 60
/// символов (предел базы). [knownIcons] — значки из набора приложения:
/// другие в релизной сборке не нарисуются.
WorkbookExtras readWorkbookExtras(
  XlsxBook book,
  WorkbookMeta meta,
  WorkbookLabels l, {
  required Set<int> knownIcons,
}) {
  final List<PlannedAccount> accounts = <PlannedAccount>[];
  final XlsxSheet? accountSheet = book.sheet(l.sheets[WorkbookSheet.accounts]!);
  if (accountSheet != null && accountSheet.rows.isNotEmpty) {
    final Map<AccountColumn, int> at = _columns(
      accountSheet.rows.first,
      AccountColumn.values,
      l.accountHeaders,
    );
    for (final List<XlsxCell?> row in accountSheet.rows.skip(1)) {
      String text(AccountColumn c) => _text(row, at[c]!);
      final String name = text(AccountColumn.name);
      if (name.isEmpty) continue;
      accounts.add(
        PlannedAccount(
          tempId: -(accounts.length + 1),
          name: name.length > 60 ? name.substring(0, 60) : name,
          type:
              _byLabel(text(AccountColumn.type), l.accountTypes) ??
              AccountType.card,
          currency: text(AccountColumn.currency).isEmpty
              ? 'KZT'
              : text(AccountColumn.currency),
          initialBalanceMinor:
              parseCellAmountMinor(text(AccountColumn.initialBalance)) ?? 0,
          archived: _yes(text(AccountColumn.archived), l),
          lastDigits: _lastDigits(row, at[AccountColumn.lastDigits]!),
        ),
      );
    }
  }
  return WorkbookExtras(
    meta: meta,
    accounts: accounts,
    categories: _categories(book, l, knownIcons),
  );
}

List<PlannedCategory> _categories(
  XlsxBook book,
  WorkbookLabels l,
  Set<int> knownIcons,
) {
  final XlsxSheet? sheet = book.sheet(l.sheets[WorkbookSheet.categories]!);
  if (sheet == null || sheet.rows.isEmpty) return const <PlannedCategory>[];
  final Map<CategoryColumn, int> at = _columns(
    sheet.rows.first,
    CategoryColumn.values,
    l.categoryHeaders,
  );
  final List<PlannedCategory> out = <PlannedCategory>[];
  for (final List<XlsxCell?> row in sheet.rows.skip(1)) {
    String text(CategoryColumn c) => _text(row, at[c]!);
    final String kk = text(CategoryColumn.nameKk);
    final String ru = text(CategoryColumn.nameRu);
    final EntryType? type = _byLabel(text(CategoryColumn.type), l.entryTypes);
    if ((kk.isEmpty && ru.isEmpty) || type == null) continue;
    if (type == EntryType.transfer) continue;
    final int? icon = int.tryParse(text(CategoryColumn.icon));
    out.add(
      PlannedCategory(
        tempId: -(out.length + 1),
        nameKk: kk.isEmpty ? ru : kk,
        nameRu: ru.isEmpty ? kk : ru,
        type: type,
        iconCodePoint: knownIcons.contains(icon) ? icon : null,
        colorValue: parseCategoryColor(text(CategoryColumn.color)),
        archived: _yes(text(CategoryColumn.archived), l),
      ),
    );
  }
  return out;
}

/// `#RRGGBB` → непрозрачный ARGB; не цвет — `null`.
int? parseCategoryColor(String text) {
  final RegExpMatch? m = RegExp(r'^#?([0-9a-fA-F]{6})$').firstMatch(text);
  if (m == null) return null;
  return 0xFF000000 | int.parse(m.group(1)!, radix: 16);
}

/// Номер колонки каждого поля по подписи в шапке. Шапка не узнана совсем
/// (другой язык, переименовали всё) — по порядку; узнана частично — чего
/// нет, того нет (`-1`).
Map<E, int> _columns<E extends Enum>(
  List<XlsxCell?> header,
  List<E> fields,
  Map<E, String> labels,
) {
  final Map<String, int> byText = <String, int>{
    for (int i = 0; i < header.length; i++)
      normalizeImportName(xlsxCellText(header[i])): i,
  };
  final Map<E, int?> found = <E, int?>{
    for (final E f in fields) f: byText[normalizeImportName(labels[f])],
  };
  final bool none = found.values.every((int? i) => i == null);
  return <E, int>{
    for (final E f in fields) f: none ? f.index : (found[f] ?? -1),
  };
}

String _text(List<XlsxCell?> row, int column) =>
    column >= 0 && column < row.length ? xlsxCellText(row[column]).trim() : '';

/// «0707» текстом или 707 числом (Excel съел ноль) → «0707»; не 4 цифры
/// — `null`.
String? _lastDigits(List<XlsxCell?> row, int column) {
  final XlsxCell? cell = column >= 0 && column < row.length
      ? row[column]
      : null;
  final String text = switch (cell) {
    XlsxNumber(:final num value) when value >= 0 && value < 10000 =>
      value.toInt().toString().padLeft(4, '0'),
    _ => xlsxCellText(cell).trim(),
  };
  return isLastDigits(text) ? text : null;
}

E? _byLabel<E>(String text, Map<E, String> labels) {
  final String key = normalizeImportName(text);
  for (final MapEntry<E, String> e in labels.entries) {
    if (normalizeImportName(e.value) == key) return e.key;
  }
  return null;
}

bool _yes(String text, WorkbookLabels l) => <String>{
  normalizeImportName(l.yes),
  'да',
  'иә',
  'yes',
  '1',
  'true',
}.contains(normalizeImportName(text));
