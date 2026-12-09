import 'dart:io';
import 'dart:typed_data';

import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/ui/category_visuals.dart';
import 'package:aqsha/core/xlsx/xlsx_book.dart';
import 'package:aqsha/core/xlsx/xlsx_reader.dart';
import 'package:aqsha/core/xlsx/xlsx_writer.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/accounts/domain/account.dart';
import 'package:aqsha/features/budgets/data/budgets_repository_impl.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/categories/domain/category.dart';
import 'package:aqsha/features/data_transfer/data/drift_table_import_store.dart';
import 'package:aqsha/features/data_transfer/domain/export_workbook.dart';
import 'package:aqsha/features/data_transfer/domain/find_table_duplicates.dart';
import 'package:aqsha/features/data_transfer/domain/import_table_entries.dart';
import 'package:aqsha/features/data_transfer/domain/preview_table_import.dart';
import 'package:aqsha/features/data_transfer/domain/table_export_file.dart';
import 'package:aqsha/features/data_transfer/domain/table_export_period.dart';
import 'package:aqsha/features/data_transfer/domain/table_file_gateway.dart';
import 'package:aqsha/features/data_transfer/presentation/cubit/table_import_cubit.dart';
import 'package:aqsha/features/data_transfer/presentation/cubit/table_import_state.dart';
import 'package:aqsha/features/data_transfer/presentation/table_labels.dart';
import 'package:aqsha/features/data_transfer/presentation/workbook_label_texts.dart';
import 'package:aqsha/features/payments/data/payments_repository_impl.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_table_file_gateway.dart';
import 'table_test_env.dart';

/// Телефон: база и всё, что нужно импорту.
class Phone {
  Phone(this.db);

  final AppDatabase db;
  late final TransactionsRepositoryImpl transactions =
      TransactionsRepositoryImpl(db);
  late final AccountsRepositoryImpl accounts = AccountsRepositoryImpl(db);
  late final CategoriesRepositoryImpl categories = CategoriesRepositoryImpl(db);

  Future<void> importFile(Uint8List bytes, {String name = 'a.xlsx'}) async {
    final TableImportCubit c = TableImportCubit(
      FakeTableFileGateway(
        picked: PickedTableFile(name: name, bytes: bytes),
      ),
      accounts,
      PreviewTableImport(
        accounts,
        categories,
        FindTableDuplicates(transactions),
      ),
      ImportTableEntries(DriftTableImportStore(db)),
      aqshaHeaders: aqshaHeaderSets(),
      decode: (List<int> b) async => decodeXlsx(b),
    )..pick();
    final TableImportMapping s =
        await c.stream.firstWhere(
              (TableImportState s) =>
                  s is TableImportMapping && s.preview != null,
            )
            as TableImportMapping;
    lastPreviewNewAccounts = s.preview!.plannedAccounts.length;
    lastPreviewPartial = s.preview!.partialWorkbook;
    lastToImport = s.preview!.toImport.length;
    await c.importAll();
    await c.close();
  }

  int lastPreviewNewAccounts = 0;
  bool lastPreviewPartial = false;
  int lastToImport = 0;

  Future<List<Account>> allAccounts() async => <Account>[
    ...await accounts.watchAccounts().first,
    ...await accounts.watchArchivedAccounts().first,
  ];

  Future<List<TransactionListItem>> all() => transactions
      .watchTransactionsBetween(DateTime(1900), DateTime(3000))
      .first;
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late TableTestEnv source;
  late int flowers;

  setUp(() async {
    source = await TableTestEnv.create();
    await (source.db.update(
      source.db.accounts,
    )..where(($AccountsTable a) => a.id.equals(source.gold))).write(
      const AccountsCompanion(
        initialBalanceMinor: Value<int>(5000000),
        // Ноль впереди: Excel не должен превратить «0707» в 707.
        lastDigits: Value<String?>('0707'),
      ),
    );
    final int old = await source.accounts.createAccount(
      name: 'Старая карта',
      type: AccountType.card,
      currency: 'KZT',
      initialBalanceMinor: 120000,
      lastDigits: '3799',
    );
    flowers = await source.categories.createCategory(
      nameKk: 'Гүлдер',
      nameRu: 'Цветы',
      type: EntryType.expense,
      iconCodePoint: CategoryVisuals.icons[5].codePoint,
      colorValue: 0xFFE91E63,
    );
    await source.transactions.createTransaction(
      accountId: source.gold,
      categoryId: flowers,
      amountMinor: 1500000,
      type: EntryType.expense,
      date: DateTime(2025, 3, 7, 18, 30),
      note: 'Апаға',
    );
    await source.transactions.createTransaction(
      accountId: source.cash,
      categoryId: await source.category('Зарплата'),
      amountMinor: 45000000,
      type: EntryType.income,
      date: DateTime(2026, 11, 25, 9),
    );
    await source.transactions.createTransaction(
      accountId: source.gold,
      amountMinor: 1000000,
      type: EntryType.transfer,
      date: DateTime(2026, 12, 4, 9, 30),
      transferAccountId: source.deposit,
    );
    await source.transactions.createTransaction(
      accountId: old,
      categoryId: await source.category('Продукты'),
      amountMinor: 20000,
      type: EntryType.expense,
      date: DateTime(2024, 5, 1, 12),
    );
    await source.accounts.archiveAccount(old);
  });
  tearDown(() => source.db.close());

  Future<Uint8List> export(TableExportPeriod period, String lang) async {
    final TableExportFile file =
        await ExportWorkbook(
          source.transactions,
          source.accounts,
          source.categories,
          BudgetsRepositoryImpl(source.db),
          PaymentsRepositoryImpl(source.db),
          encode: (XlsxBook b) async => encodeXlsx(b),
        )(
          tableExportRange(period, today: DateTime(2026, 12, 7)),
          workbookLabelsFor(lang),
        );
    return file.bytes;
  }

  List<String> accountsView(List<Account> list) => <String>[
    for (final Account a in list)
      '${a.name}|${a.type}|${a.currency}|${a.initialBalanceMinor}|'
          '${a.balanceMinor}|${a.isArchived}|${a.lastDigits}',
  ]..sort();

  List<String> operationsView(List<TransactionListItem> list) => <String>[
    for (final TransactionListItem t in list)
      '${t.date}|${t.amountMinor}|${t.type}|${t.accountName}|'
          '${t.transferAccountName}|${t.categoryNameRu}|${t.note}',
  ]..sort();

  for (final String lang in <String>['ru', 'kk']) {
    test('переезд ($lang): «Всё время» в чистую базу — те же счета, '
        'балансы, категории и операции', () async {
      final Phone phone = Phone(
        AppDatabase.forTesting(NativeDatabase.memory()),
      );
      addTearDown(phone.db.close);
      await phone.importFile(await export(TableExportPeriod.allTime, lang));

      expect(phone.lastPreviewNewAccounts, 4);
      expect(phone.lastPreviewPartial, isFalse);
      expect(
        accountsView(await phone.allAccounts()),
        accountsView(<Account>[
          ...await source.accounts.watchAccounts().first,
          ...await source.accounts.watchArchivedAccounts().first,
        ]),
      );
      expect(
        operationsView(await phone.all()),
        operationsView(
          await source.transactions
              .watchTransactionsBetween(DateTime(1900), DateTime(3000))
              .first,
        ),
      );
      final Category copied = (await phone.categories.watchCategories().first)
          .singleWhere((Category c) => c.nameRu == 'Цветы');
      expect(copied.nameKk, 'Гүлдер');
      expect(copied.iconCodePoint, CategoryVisuals.icons[5].codePoint);
      expect(copied.colorValue, 0xFFE91E63);
    });
  }

  test('тот же файл второй раз — ни новых операций, ни новых счетов', () async {
    final Phone phone = Phone(AppDatabase.forTesting(NativeDatabase.memory()));
    addTearDown(phone.db.close);
    final Uint8List bytes = await export(TableExportPeriod.allTime, 'ru');
    await phone.importFile(bytes);
    final int accounts = (await phone.allAccounts()).length;
    final int categories =
        (await phone.db.select(phone.db.categories).get()).length;

    await phone.importFile(bytes);
    expect(phone.lastToImport, 0);
    expect(phone.lastPreviewNewAccounts, 0);
    expect(await phone.allAccounts(), hasLength(accounts));
    expect(
      await phone.db.select(phone.db.categories).get(),
      hasLength(categories),
    );
  });

  test('файл за год — предупреждение в предпросмотре', () async {
    final Phone phone = Phone(AppDatabase.forTesting(NativeDatabase.memory()));
    addTearDown(phone.db.close);
    await phone.importFile(await export(TableExportPeriod.thisYear, 'ru'));
    expect(phone.lastPreviewPartial, isTrue);
    expect(await phone.all(), hasLength(2));
  });

  test('в ту же базу свой файл ничего не меняет', () async {
    final List<String> before = accountsView(<Account>[
      ...await source.accounts.watchAccounts().first,
      ...await source.accounts.watchArchivedAccounts().first,
    ]);
    final Phone same = Phone(source.db);
    await same.importFile(await export(TableExportPeriod.allTime, 'ru'));
    expect(same.lastToImport, 0);
    expect(same.lastPreviewNewAccounts, 0);
    expect(accountsView(await same.allAccounts()), before);
  });

  for (final (String app, String file, String note)
      in <(String, String, String)>[
        ('Numbers', 'numbers_edited.xlsx', 'добавлено в Numbers'),
        (
          'Google Таблицы',
          'google_sheets_edited.xlsx',
          'добавлено в Google Таблицах',
        ),
      ]) {
    test(
      '$app: книга с добавленной строкой — записана одна, остальные дубли',
      () async {
        final Phone same = Phone(source.db);
        await same.importFile(
          File('test/fixtures/xlsx/$file').readAsBytesSync(),
        );
        expect(same.lastToImport, 1);
        expect(same.lastPreviewNewAccounts, 0);
        final TransactionListItem added = (await same.all()).singleWhere(
          (TransactionListItem t) => t.note == note,
        );
        expect(
          <int>[added.date.year, added.date.month, added.date.day],
          <int>[2026, 12, 8],
        );
        expect(added.amountMinor, 320000);
        expect(added.type, EntryType.expense);
        expect(added.accountName, 'Kaspi Gold');
        expect(added.categoryNameRu, 'Продукты');
      },
    );
  }
}
