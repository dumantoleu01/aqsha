import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/transaction.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late TransactionsRepositoryImpl repo;
  late int accountId;
  late int food;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = TransactionsRepositoryImpl(db);
    accountId = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card),
        );
    final List<CategoryRow> cats = await db.select(db.categories).get();
    food = cats.firstWhere((CategoryRow c) => c.nameRu == 'Продукты').id;
  });
  tearDown(() => db.close());

  Future<int> add(
    DateTime date, {
    String? hash,
    int? categoryId,
    TransactionStatus status = TransactionStatus.confirmed,
    TransactionSource source = TransactionSource.manual,
  }) => repo.createTransaction(
    accountId: accountId,
    categoryId: categoryId,
    amountMinor: 1000,
    type: EntryType.expense,
    date: date,
    importHash: hash,
    status: status,
    source: source,
  );

  test(
    'findByImportHash возвращает операцию со статусом и источником',
    () async {
      await add(
        DateTime(2026, 12, 3),
        hash: 'cap:A',
        status: TransactionStatus.draft,
        source: TransactionSource.walletPay,
      );
      final Transaction? t = await repo.findByImportHash('cap:A');
      expect(t, isNotNull);
      expect(t!.status, TransactionStatus.draft);
      expect(t.source, TransactionSource.walletPay);
      expect(await repo.findByImportHash('cap:B'), isNull);
    },
  );

  test('findInRange включает границы и не берёт лишнего', () async {
    await add(DateTime(2026, 12, 3, 10));
    await add(DateTime(2026, 12, 3, 10, 5));
    await add(DateTime(2026, 12, 3, 10, 6));
    final List<Transaction> found = await repo.findInRange(
      from: DateTime(2026, 12, 3, 10),
      to: DateTime(2026, 12, 3, 10, 5),
    );
    expect(found, hasLength(2));
  });

  test(
    'countConfirmedByCategory: только подтверждённые с даты, по типу',
    () async {
      await add(DateTime(2026, 12, 1), categoryId: food);
      await add(DateTime(2026, 12, 2), categoryId: food);
      await add(
        DateTime(2026, 12, 2),
        categoryId: food,
        status: TransactionStatus.draft,
      );
      await add(DateTime(2026, 8, 1), categoryId: food); // старее периода
      final Map<int, int> usage = await repo.countConfirmedByCategory(
        since: DateTime(2026, 9, 4),
        type: EntryType.expense,
      );
      expect(usage, <int, int>{food: 2});
    },
  );

  test('countConfirmedByCategory: перевод не считается расходом', () async {
    final int cash = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Наличные', type: AccountType.cash),
        );
    await add(DateTime(2026, 12, 1), categoryId: food);
    await repo.createTransaction(
      accountId: accountId,
      transferAccountId: cash,
      categoryId: food,
      amountMinor: 1000,
      type: EntryType.transfer,
      date: DateTime(2026, 12, 2),
    );

    final Map<int, int> usage = await repo.countConfirmedByCategory(
      since: DateTime(2026, 11),
      type: EntryType.expense,
    );
    expect(usage, <int, int>{food: 1});
  });
}
