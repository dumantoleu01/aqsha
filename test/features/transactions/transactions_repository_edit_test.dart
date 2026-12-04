import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/transaction.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late TransactionsRepositoryImpl repo;
  late int gold;
  late int cash;
  late int food;
  late int cafe;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = TransactionsRepositoryImpl(db);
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
    final List<CategoryRow> cats = await db.select(db.categories).get();
    food = cats.firstWhere((CategoryRow c) => c.nameRu == 'Продукты').id;
    cafe = cats
        .firstWhere((CategoryRow c) => c.nameRu == 'Кафе и рестораны')
        .id;
  });
  tearDown(() => db.close());

  Future<int> spend(int amount, {String? hash, int? categoryId}) =>
      repo.createTransaction(
        accountId: gold,
        categoryId: categoryId ?? food,
        amountMinor: amount,
        type: EntryType.expense,
        date: DateTime(2026, 12, 3, 14),
        merchant: 'MAGNUM',
        importHash: hash,
        source: hash == null ? null : TransactionSource.autoPush,
      );

  test('перевод в ленте: оба счёта с id и именами', () async {
    await repo.createTransaction(
      accountId: gold,
      transferAccountId: cash,
      amountMinor: 5000000,
      type: EntryType.transfer,
      date: DateTime(2026, 12, 4),
    );

    final TransactionListItem item =
        (await repo.watchTransactions().first).single;
    expect(
      (item.accountId, item.transferAccountId, item.title('ru')),
      (gold, cash, 'Kaspi Gold → Наличные'),
    );
  });

  test('findById: все поля, включая хэш автозаписи; нет — null', () async {
    final int id = await spend(350000, hash: 'cap:A');

    final Transaction t = (await repo.findById(id))!;
    expect(
      (t.accountId, t.categoryId, t.amountMinor, t.merchant, t.importHash),
      (gold, food, 350000, 'MAGNUM', 'cap:A'),
    );
    expect(t.source, TransactionSource.autoPush);
    expect(await repo.findById(id + 1), isNull);
  });

  test('правка автозаписи меняет поля, но сохраняет источник и хэш', () async {
    final int id = await spend(350000, hash: 'cap:A');
    final Transaction original = (await repo.findById(id))!;

    await repo.updateTransaction(
      original.copyWith(
        accountId: cash,
        categoryId: cafe,
        amountMinor: 420000,
        date: DateTime(2026, 11, 28, 19),
        note: 'с друзьями',
        // Даже если в модели что-то иное — источник и хэш не трогаются.
        source: TransactionSource.manual,
        importHash: null,
      ),
    );

    final Transaction t = (await repo.findById(id))!;
    expect(
      (t.accountId, t.categoryId, t.amountMinor, t.note),
      (cash, cafe, 420000, 'с друзьями'),
    );
    expect(t.date, DateTime(2026, 11, 28, 19));
    expect((t.source, t.importHash), (TransactionSource.autoPush, 'cap:A'));
    expect(t.status, TransactionStatus.confirmed);
  });

  test('расход → перевод и обратно: счёт-получатель и категория', () async {
    final int id = await spend(100000);
    final Transaction original = (await repo.findById(id))!;

    await repo.updateTransaction(
      original.copyWith(
        type: EntryType.transfer,
        transferAccountId: cash,
        categoryId: null,
      ),
    );
    Transaction t = (await repo.findById(id))!;
    expect(
      (t.type, t.transferAccountId, t.categoryId),
      (EntryType.transfer, cash, null),
    );

    await repo.updateTransaction(
      t.copyWith(type: EntryType.expense, transferAccountId: null),
    );
    t = (await repo.findById(id))!;
    expect((t.type, t.transferAccountId), (EntryType.expense, null));
  });

  test('массово: сменить категорию и счёт только у выбранных', () async {
    final int a = await spend(100);
    final int b = await spend(200);
    final int c = await spend(300);

    await repo.setCategory(<int>{a, b}, cafe);
    await repo.setAccount(<int>{b, c}, cash);

    final List<Transaction> all = <Transaction>[
      for (final int id in <int>[a, b, c]) (await repo.findById(id))!,
    ];
    expect(all.map((Transaction t) => t.categoryId), <int>[cafe, cafe, food]);
    expect(all.map((Transaction t) => t.accountId), <int>[gold, cash, cash]);
  });

  test('массовое удаление возвращает записи, «Отменить» — как было', () async {
    final int a = await spend(100, hash: 'cap:A');
    final int b = await spend(200);
    final int keep = await spend(300);
    final List<TransactionRow> before = await db.select(db.transactions).get();

    final List<Transaction> deleted = await repo.deleteTransactions(<int>{
      a,
      b,
    });
    expect(deleted.map((Transaction t) => t.id), unorderedEquals(<int>[a, b]));
    expect(
      (await repo.watchTransactions().first).map(
        (TransactionListItem i) => i.id,
      ),
      <int>[keep],
    );

    await repo.restoreTransactions(deleted);
    expect(await db.select(db.transactions).get(), unorderedEquals(before));
  });
}
