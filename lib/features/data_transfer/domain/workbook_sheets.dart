import '../../../core/enums.dart';
import '../../../core/xlsx/xlsx_book.dart';
import '../../accounts/domain/account.dart';
import '../../categories/domain/category.dart';
import '../../transactions/domain/transaction_list_item.dart';
import 'transaction_export_row.dart';
import 'workbook_labels.dart';

/// Лист операций одного типа [type] («Расходы», «Доходы», «Переводы»):
/// шапка как у CSV (так свой файл узнаётся при импорте), строки по
/// [transactionExportCells], суммы без минуса.
XlsxSheet entrySheet(
  EntryType type,
  List<TransactionListItem> items,
  WorkbookLabels l,
) => XlsxSheet(
  name: l.sheets[entrySheets[type]!]!,
  header: true,
  rows: <List<XlsxCell?>>[
    <XlsxCell?>[for (final String h in l.operations.headerRow) XlsxText(h)],
    for (final TransactionListItem t in exportOrder(items))
      if (t.type == type)
        transactionExportCells(t, l.operations, signed: false),
  ],
);

/// Лист «Счета»: активные, потом архивные, в порядке приложения.
XlsxSheet accountsSheet(List<Account> accounts, WorkbookLabels l) {
  final List<Account> sorted = <Account>[...accounts]
    ..sort(
      (Account a, Account b) => _order(
        a.isArchived,
        a.sortOrder,
        a.id,
        b.isArchived,
        b.sortOrder,
        b.id,
      ),
    );
  return XlsxSheet(
    name: l.sheets[WorkbookSheet.accounts]!,
    header: true,
    rows: <List<XlsxCell?>>[
      workbookHeader(AccountColumn.values, l.accountHeaders),
      for (final Account a in sorted)
        <XlsxCell?>[
          XlsxText(a.name),
          XlsxText(l.accountTypes[a.type]!),
          XlsxText(a.currency),
          XlsxNumber(a.initialBalanceMinor / 100, money: true),
          XlsxNumber(a.balanceMinor / 100, money: true),
          XlsxText(a.isArchived ? l.yes : l.no),
          // Текстом: числом Excel потеряет ноль в «0707».
          if (a.lastDigits case final String digits) XlsxText(digits) else null,
        ],
    ],
    lists: <XlsxList>[
      XlsxList(AccountColumn.type.index, <String>[
        for (final AccountType t in AccountType.values) l.accountTypes[t]!,
      ]),
    ],
  );
}

/// Лист «Категории»: расходы, потом доходы; имена на обоих языках,
/// значок кодом, цвет — `#RRGGBB`.
XlsxSheet categoriesSheet(List<Category> categories, WorkbookLabels l) {
  final List<Category> sorted = <Category>[...categories]
    ..sort((Category a, Category b) {
      final int byType = _typeRank(a.type).compareTo(_typeRank(b.type));
      if (byType != 0) return byType;
      return _order(
        a.isArchived,
        a.sortOrder,
        a.id,
        b.isArchived,
        b.sortOrder,
        b.id,
      );
    });
  return XlsxSheet(
    name: l.sheets[WorkbookSheet.categories]!,
    header: true,
    rows: <List<XlsxCell?>>[
      workbookHeader(CategoryColumn.values, l.categoryHeaders),
      for (final Category c in sorted)
        <XlsxCell?>[
          XlsxText(c.nameKk),
          XlsxText(c.nameRu),
          XlsxText(l.entryTypes[c.type]!),
          if (c.iconCodePoint case final int icon) XlsxNumber(icon) else null,
          if (c.colorValue case final int color)
            XlsxText(categoryColorText(color))
          else
            null,
          XlsxText(c.isArchived ? l.yes : l.no),
        ],
    ],
  );
}

/// Шапка листа: подписи колонок [columns] по порядку.
List<XlsxCell?> workbookHeader<E extends Enum>(
  List<E> columns,
  Map<E, String> labels,
) => <XlsxCell?>[for (final E c in columns) XlsxText(labels[c] ?? c.name)];

/// Цвет ARGB → `#RRGGBB` (прозрачность не пишем).
String categoryColorText(int argb) =>
    '#${(argb & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

int _typeRank(EntryType t) => t == EntryType.expense ? 0 : 1;

/// Активные раньше архивных, дальше — порядок приложения и номер.
int _order(bool aArch, int aSort, int aId, bool bArch, int bSort, int bId) {
  if (aArch != bArch) return aArch ? 1 : -1;
  if (aSort != bSort) return aSort.compareTo(bSort);
  return aId.compareTo(bId);
}
