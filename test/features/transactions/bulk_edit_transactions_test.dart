import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/categories/domain/category.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/bulk_edit_transactions.dart';
import 'package:aqsha/features/transactions/domain/transaction.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late TransactionsRepositoryImpl repo;
  late BulkEditTransactions bulk;
  late int gold;
  late int cash;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = TransactionsRepositoryImpl(db);
    bulk = BulkEditTransactions(repo);
    gold = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi Gold', type: AccountType.card),
        );
    cash = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Наличные', type: AccountType.cash),
        );
  });
  tearDown(() => db.close());

  Future<int> add(EntryType type, {int? to}) => repo.createTransaction(
    accountId: gold,
    transferAccountId: to,
    amountMinor: 100,
    type: type,
    date: DateTime(2026, 12, 4),
  );

  Future<List<TransactionListItem>> items() => repo.watchTransactions().first;

  Future<Transaction> get(int id) async => (await repo.findById(id))!;

  test('категория — только операциям её типа, переводы пропускаются', () async {
    final int spend = await add(EntryType.expense);
    final int salary = await add(EntryType.income);
    final int transfer = await add(EntryType.transfer, to: cash);
    final CategoryRow cafe = (await db.select(db.categories).get()).firstWhere(
      (CategoryRow c) => c.nameRu == 'Кафе и рестораны',
    );

    final int changed = await bulk.setCategory(
      await items(),
      Category(
        id: cafe.id,
        nameKk: cafe.nameKk,
        nameRu: cafe.nameRu,
        type: EntryType.expense,
      ),
    );

    expect(changed, 1);
    expect((await get(spend)).categoryId, cafe.id);
    expect((await get(salary)).categoryId, isNull);
    expect((await get(transfer)).categoryId, isNull);
  });

  test('счёт: перевод на этот же счёт не превращается в «сам себе»', () async {
    final int spend = await add(EntryType.expense);
    final int toCash = await add(EntryType.transfer, to: cash);

    final int changed = await bulk.setAccount(await items(), cash);

    expect(changed, 1);
    expect((await get(spend)).accountId, cash);
    expect((await get(toCash)).accountId, gold);
  });

  test('удаление и «Отменить»', () async {
    final int a = await add(EntryType.expense);
    final int b = await add(EntryType.income);

    final List<Transaction> deleted = await bulk.delete(<int>{a, b});
    expect(await items(), isEmpty);

    await bulk.undoDelete(deleted);
    expect(
      (await items()).map((TransactionListItem i) => i.id),
      unorderedEquals(<int>[a, b]),
    );
  });

  group('categoryTypeOf', () {
    TransactionListItem item(EntryType type) => TransactionListItem(
      id: type.index,
      amountMinor: 1,
      type: type,
      date: DateTime(2026, 12, 4),
      accountName: 'Kaspi',
    );

    test('один тип (переводы не в счёт) → этот тип', () {
      expect(
        BulkEditTransactions.categoryTypeOf(<TransactionListItem>[
          item(EntryType.expense),
          item(EntryType.transfer),
        ]),
        EntryType.expense,
      );
    });

    test('доходы вместе с расходами или одни переводы → null', () {
      expect(
        BulkEditTransactions.categoryTypeOf(<TransactionListItem>[
          item(EntryType.expense),
          item(EntryType.income),
        ]),
        isNull,
      );
      expect(
        BulkEditTransactions.categoryTypeOf(<TransactionListItem>[
          item(EntryType.transfer),
        ]),
        isNull,
      );
    });
  });
}
