import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/domain/account.dart';
import 'package:aqsha/features/categories/domain/category.dart';
import 'package:aqsha/features/data_transfer/domain/table_entry_draft.dart';
import 'package:aqsha/features/data_transfer/domain/table_import_plan.dart';
import 'package:aqsha/features/data_transfer/domain/table_rows.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const List<Account> accounts = <Account>[
    Account(id: 1, name: 'Kaspi Gold', type: AccountType.card),
    Account(id: 2, name: 'Наличные', type: AccountType.cash),
    Account(
      id: 3,
      name: 'Старая карта',
      type: AccountType.card,
      isArchived: true,
    ),
  ];
  const List<Category> categories = <Category>[
    Category(
      id: 10,
      nameKk: 'Кафе',
      nameRu: 'Кафе и рестораны',
      type: EntryType.expense,
    ),
    Category(
      id: 11,
      nameKk: 'Азық-түлік',
      nameRu: 'Продукты',
      type: EntryType.expense,
    ),
    Category(
      id: 12,
      nameKk: 'Жалақы',
      nameRu: 'Зарплата',
      type: EntryType.income,
    ),
  ];

  TableEntryDraft draft({
    EntryType type = EntryType.expense,
    String? category,
    String? account,
    String? to,
  }) => TableEntryDraft(
    date: DateTime(2026, 12, 3),
    amountMinor: 100000,
    type: type,
    category: category,
    account: account,
    transferAccount: to,
  );

  TableImportPlan plan(List<TableEntryDraft> drafts) => planTableImport(
    reading: TableRowsReading(drafts, const <TableSkipReason, int>{
      TableSkipReason.noDate: 1,
    }),
    accounts: accounts,
    categories: categories,
    defaultAccountId: 2,
  );

  test('категория по имени kk или ru, без регистра и пробелов по краям', () {
    final TableImportPlan p = plan(<TableEntryDraft>[
      draft(category: '  ПРОДУКТЫ '),
      draft(category: 'кафе'),
      draft(category: 'Жалақы', type: EntryType.income),
    ]);
    expect(p.entries.map((TableImportEntry e) => e.categoryId), <int>[
      11,
      10,
      12,
    ]);
    expect(p.newCategories, isEmpty);
    expect(p.skipped, <TableSkipReason, int>{TableSkipReason.noDate: 1});
  });

  test('ненайденные категории — новые, по одной на имя и тип', () {
    final TableImportPlan p = plan(<TableEntryDraft>[
      draft(category: 'Подарки'),
      draft(category: 'подарки '),
      draft(category: 'Подарки', type: EntryType.income),
      draft(category: 'Продукты', type: EntryType.income),
    ]);
    expect(p.newCategories, const <NewTableCategory>[
      NewTableCategory(name: 'Подарки', type: EntryType.expense),
      NewTableCategory(name: 'Подарки', type: EntryType.income),
      NewTableCategory(name: 'Продукты', type: EntryType.income),
    ]);
    expect(p.entries.map((TableImportEntry e) => e.newCategory), <int?>[
      0,
      0,
      1,
      2,
    ]);
    expect(
      p.entries.every((TableImportEntry e) => e.categoryId == null),
      isTrue,
    );
  });

  test('счёт по имени (и архивный), иначе — выбранный на экране', () {
    final TableImportPlan p = plan(<TableEntryDraft>[
      draft(account: 'kaspi gold'),
      draft(account: 'Старая карта'),
      draft(account: 'Halyk'),
      draft(),
    ]);
    expect(p.entries.map((TableImportEntry e) => e.accountId), <int>[
      1,
      3,
      2,
      2,
    ]);
  });

  test('перевод: без категории; без счёта получателя — пропуск', () {
    final TableImportPlan p = plan(<TableEntryDraft>[
      draft(
        type: EntryType.transfer,
        account: 'Kaspi Gold',
        to: 'Наличные',
        category: 'Кафе',
      ),
      draft(type: EntryType.transfer, account: 'Kaspi Gold', to: 'Halyk'),
      draft(type: EntryType.transfer, account: 'Kaspi Gold', to: 'Kaspi Gold'),
    ]);
    expect(p.entries, hasLength(1));
    expect(p.entries.single.accountId, 1);
    expect(p.entries.single.transferAccountId, 2);
    expect(p.entries.single.categoryId, isNull);
    expect(p.entries.single.newCategory, isNull);
    expect(p.skipped[TableSkipReason.noTransferAccount], 2);
  });
}
