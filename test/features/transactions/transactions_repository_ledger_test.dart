import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/transaction_filter.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// Записи за период, поиск с фильтрами и расходы по месяцам года.
void main() {
  late AppDatabase db;
  late TransactionsRepositoryImpl repo;
  late int gold;
  late int halyk;
  late int transport;
  late int food;
  late int salary;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = TransactionsRepositoryImpl(db);
    Future<int> account(String name) => db
        .into(db.accounts)
        .insert(AccountsCompanion.insert(name: name, type: AccountType.card));
    gold = await account('Kaspi Gold');
    halyk = await account('Halyk');
    final List<CategoryRow> cats = await db.select(db.categories).get();
    int cat(String ru) => cats.firstWhere((CategoryRow c) => c.nameRu == ru).id;
    transport = cat('Транспорт');
    food = cat('Продукты');
    salary = cat('Зарплата');
  });
  tearDown(() => db.close());

  Future<int> add(
    DateTime date,
    int tenge, {
    EntryType type = EntryType.expense,
    int? account,
    int? categoryId,
    String? note,
    String? merchant,
    int? to,
    TransactionSource source = TransactionSource.manual,
    TransactionStatus status = TransactionStatus.confirmed,
  }) => repo.createTransaction(
    accountId: account ?? gold,
    categoryId: categoryId,
    amountMinor: tenge * 100,
    type: type,
    date: date,
    note: note,
    merchant: merchant,
    transferAccountId: to,
    source: source,
    status: status,
  );

  List<int> ids(List<TransactionListItem> items) =>
      items.map((TransactionListItem i) => i.id).toList();

  group('записи за период', () {
    test(
      'только подтверждённые, с from включительно до to, свежие сверху',
      () async {
        await add(DateTime(2026, 11, 30, 23, 59), 100);
        final int a = await add(DateTime(2026, 12, 1), 200);
        final int b = await add(DateTime(2026, 12, 31, 23, 59), 300);
        await add(DateTime(2027, 1, 1), 400);
        await add(DateTime(2026, 12, 5), 500, status: TransactionStatus.draft);

        final List<TransactionListItem> items = await repo
            .watchTransactionsBetween(DateTime(2026, 12), DateTime(2027))
            .first;
        expect(ids(items), <int>[b, a]);
      },
    );

    test('по счетам: их записи и переводы на них', () async {
      final int coffee = await add(DateTime(2026, 12, 3), 100);
      await add(DateTime(2026, 12, 4), 200, account: halyk);
      final int toGold = await add(
        DateTime(2026, 12, 5),
        300,
        type: EntryType.transfer,
        account: halyk,
        to: gold,
      );
      await add(DateTime(2026, 11, 5), 400);

      final List<TransactionListItem> items = await repo
          .watchTransactionsBetween(
            DateTime(2026, 12),
            DateTime(2027),
            accountIds: <int>{gold},
          )
          .first;
      expect(ids(items), <int>[toGold, coffee]);
    });
  });

  group('поиск', () {
    late int taxi;
    late int magnum;
    late int salaryId;
    late int transfer;

    setUp(() async {
      taxi = await add(
        DateTime(2026, 12, 17, 9),
        1890,
        categoryId: transport,
        note: 'такси до работы',
        merchant: 'Yandex Go',
        source: TransactionSource.walletPay,
      );
      magnum = await add(
        DateTime(2026, 11, 28),
        3500,
        account: halyk,
        categoryId: food,
        merchant: 'MAGNUM',
        source: TransactionSource.autoPush,
      );
      salaryId = await add(
        DateTime(2026, 12, 16),
        450000,
        type: EntryType.income,
        categoryId: salary,
      );
      transfer = await add(
        DateTime(2026, 10, 3),
        50000,
        type: EntryType.transfer,
        account: halyk,
        to: gold,
        note: 'на депозит',
      );
      await add(
        DateTime(2026, 12, 17, 10),
        1890,
        note: 'такси черновик',
        status: TransactionStatus.draft,
      );
    });

    Future<List<int>> search(TransactionFilter f) async =>
        ids(await repo.watchSearch(f).first);

    test(
      'по заметке, месту и названию категории — без учёта регистра',
      () async {
        expect(await search(const TransactionFilter(text: 'ТАКСИ')), <int>[
          taxi,
        ]);
        expect(await search(const TransactionFilter(text: 'magnum')), <int>[
          magnum,
        ]);
        expect(await search(const TransactionFilter(text: 'транспорт')), <int>[
          taxi,
        ]);
        expect(await search(const TransactionFilter(text: 'көлік')), <int>[
          taxi,
        ]);
      },
    );

    test('по сумме: «1890» и «1 890» находят 1 890 ₸', () async {
      expect(await search(const TransactionFilter(text: '1890')), <int>[taxi]);
      expect(await search(const TransactionFilter(text: '1 890')), <int>[taxi]);
      expect(await search(const TransactionFilter(text: '189')), isEmpty);
    });

    test('по всем месяцам, свежие сверху; черновики не ищутся', () async {
      expect(
        // «а» есть в «такси», «Зарплата», «Азық-түлік» и «на депозит».
        await search(const TransactionFilter(text: 'а')),
        <int>[taxi, salaryId, magnum, transfer],
      );
    });

    test('фильтры: счёт (и счёт перевода), категория, тип, источник', () async {
      expect(await search(TransactionFilter(accountIds: <int>{halyk})), <int>[
        magnum,
        transfer,
      ]);
      expect(await search(TransactionFilter(accountIds: <int>{gold})), <int>[
        taxi,
        salaryId,
        transfer,
      ]);
      expect(
        await search(TransactionFilter(categoryIds: <int>{food, salary})),
        <int>[salaryId, magnum],
      );
      expect(
        await search(
          const TransactionFilter(types: <EntryType>{EntryType.transfer}),
        ),
        <int>[transfer],
      );
      expect(
        await search(
          const TransactionFilter(
            sources: <TransactionSource>{
              TransactionSource.walletPay,
              TransactionSource.autoPush,
            },
          ),
        ),
        <int>[taxi, magnum],
      );
    });

    test('период: с начала включительно до конца — не включая', () async {
      expect(
        await search(
          TransactionFilter(
            from: DateTime(2026, 12),
            to: DateTime(2026, 12, 17),
          ),
        ),
        <int>[salaryId],
      );
      // Категория за период — как из «Отчётов» по тапу на категорию.
      expect(
        await search(
          TransactionFilter(
            categoryIds: <int>{transport},
            types: const <EntryType>{EntryType.expense},
            from: DateTime(2026, 12),
            to: DateTime(2027),
          ),
        ),
        <int>[taxi],
      );
      expect(
        await search(TransactionFilter(from: DateTime(2026, 12, 18))),
        isEmpty,
      );
    });

    test('текст и фильтры вместе', () async {
      expect(
        await search(
          TransactionFilter(text: 'такси', accountIds: <int>{halyk}),
        ),
        isEmpty,
      );
    });
  });

  test('расходы по месяцам года: только подтверждённые расходы', () async {
    await add(DateTime(2026, 1, 1), 1000);
    await add(DateTime(2026, 1, 31, 23, 59), 500);
    await add(DateTime(2026, 12, 17), 1890);
    await add(DateTime(2026, 12, 16), 450000, type: EntryType.income);
    await add(
      DateTime(2026, 12, 3),
      50000,
      type: EntryType.transfer,
      to: halyk,
    );
    await add(DateTime(2026, 12, 2), 700, status: TransactionStatus.draft);
    await add(DateTime(2025, 12, 31), 9999);

    expect(await repo.expenseByMonth(2026), <int, int>{1: 150000, 12: 189000});
  });
}
