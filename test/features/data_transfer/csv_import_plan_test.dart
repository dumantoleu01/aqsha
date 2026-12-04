import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/domain/account.dart';
import 'package:aqsha/features/categories/domain/category.dart';
import 'package:aqsha/features/data_transfer/domain/csv_entry_draft.dart';
import 'package:aqsha/features/data_transfer/domain/csv_import_plan.dart';
import 'package:aqsha/features/data_transfer/domain/csv_rows.dart';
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

  CsvEntryDraft draft({
    EntryType type = EntryType.expense,
    String? category,
    String? account,
    String? to,
  }) => CsvEntryDraft(
    date: DateTime(2026, 12, 3),
    amountMinor: 100000,
    type: type,
    category: category,
    account: account,
    transferAccount: to,
  );

  CsvImportPlan plan(List<CsvEntryDraft> drafts) => planCsvImport(
    reading: CsvRowsReading(drafts, const <CsvSkipReason, int>{
      CsvSkipReason.noDate: 1,
    }),
    accounts: accounts,
    categories: categories,
    defaultAccountId: 2,
  );

  test('категория по имени kk или ru, без регистра и пробелов по краям', () {
    final CsvImportPlan p = plan(<CsvEntryDraft>[
      draft(category: '  ПРОДУКТЫ '),
      draft(category: 'кафе'),
      draft(category: 'Жалақы', type: EntryType.income),
    ]);
    expect(p.entries.map((CsvImportEntry e) => e.categoryId), <int>[
      11,
      10,
      12,
    ]);
    expect(p.newCategories, isEmpty);
    expect(p.skipped, <CsvSkipReason, int>{CsvSkipReason.noDate: 1});
  });

  test('ненайденные категории — новые, по одной на имя и тип', () {
    final CsvImportPlan p = plan(<CsvEntryDraft>[
      draft(category: 'Подарки'),
      draft(category: 'подарки '),
      draft(category: 'Подарки', type: EntryType.income),
      draft(category: 'Продукты', type: EntryType.income),
    ]);
    expect(p.newCategories, const <NewCsvCategory>[
      NewCsvCategory(name: 'Подарки', type: EntryType.expense),
      NewCsvCategory(name: 'Подарки', type: EntryType.income),
      NewCsvCategory(name: 'Продукты', type: EntryType.income),
    ]);
    expect(p.entries.map((CsvImportEntry e) => e.newCategory), <int?>[
      0,
      0,
      1,
      2,
    ]);
    expect(p.entries.every((CsvImportEntry e) => e.categoryId == null), isTrue);
  });

  test('счёт по имени (и архивный), иначе — выбранный на экране', () {
    final CsvImportPlan p = plan(<CsvEntryDraft>[
      draft(account: 'kaspi gold'),
      draft(account: 'Старая карта'),
      draft(account: 'Halyk'),
      draft(),
    ]);
    expect(p.entries.map((CsvImportEntry e) => e.accountId), <int>[1, 3, 2, 2]);
  });

  test('перевод: без категории; без счёта получателя — пропуск', () {
    final CsvImportPlan p = plan(<CsvEntryDraft>[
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
    expect(p.skipped[CsvSkipReason.noTransferAccount], 2);
  });
}
