import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/budgets/data/budgets_repository_impl.dart';
import 'package:aqsha/features/budgets/domain/budget_progress.dart';
import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late BudgetsRepositoryImpl repo;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = BudgetsRepositoryImpl(db);
  });
  tearDown(() => db.close());

  test('spent учитывает только нужную категорию и текущий период', () async {
    final List<CategoryRow> expenses = (await db.select(db.categories).get())
        .where((CategoryRow c) => c.type == EntryType.expense)
        .toList();
    final int catA = expenses[0].id;
    final int catB = expenses[1].id;

    final int accountId = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Касса', type: AccountType.cash),
        );

    Future<void> addExpense(int categoryId, int amount, DateTime date) => db
        .into(db.transactions)
        .insert(
          TransactionsCompanion.insert(
            accountId: accountId,
            categoryId: Value<int?>(categoryId),
            amountMinor: amount,
            type: EntryType.expense,
            date: date,
          ),
        );

    final DateTime now = DateTime.now();
    final DateTime lastMonth = DateTime(now.year, now.month - 1, 15);

    await repo.createBudget(
      categoryId: catA,
      period: BudgetPeriod.month,
      limitMinor: 100000, // лимит 1000 ₸
    );
    await addExpense(catA, 30000, now); // в периоде, та категория → считается
    await addExpense(catB, 50000, now); // другая категория → нет
    await addExpense(catA, 99999, lastMonth); // прошлый месяц → нет

    final List<BudgetProgress> budgets = await repo.watchBudgets().first;
    expect(budgets, hasLength(1));
    expect(budgets.single.spentMinor, 30000);
    expect(budgets.single.isOver, isFalse);
    expect(budgets.single.ratio, closeTo(0.3, 0.001));
  });

  test('isOver когда расходы превышают лимит', () async {
    final int catId = (await db.select(db.categories).get())
        .firstWhere((CategoryRow c) => c.type == EntryType.expense)
        .id;
    final int accountId = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Касса', type: AccountType.cash),
        );
    await repo.createBudget(
      categoryId: catId,
      period: BudgetPeriod.month,
      limitMinor: 10000,
    );
    await db
        .into(db.transactions)
        .insert(
          TransactionsCompanion.insert(
            accountId: accountId,
            categoryId: Value<int?>(catId),
            amountMinor: 15000,
            type: EntryType.expense,
            date: DateTime.now(),
          ),
        );

    final List<BudgetProgress> budgets = await repo.watchBudgets().first;
    expect(budgets.single.isOver, isTrue);
  });

  test('перевод с категорией бюджета в траты бюджета не входит', () async {
    final int food = (await db.select(db.categories).get())
        .firstWhere((CategoryRow c) => c.type == EntryType.expense)
        .id;
    final int gold = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi Gold', type: AccountType.card),
        );
    final int cash = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Наличные', type: AccountType.cash),
        );
    await repo.createBudget(
      categoryId: food,
      period: BudgetPeriod.month,
      limitMinor: 100000,
    );
    await db
        .into(db.transactions)
        .insert(
          TransactionsCompanion.insert(
            accountId: gold,
            transferAccountId: Value<int?>(cash),
            categoryId: Value<int?>(food),
            amountMinor: 40000,
            type: EntryType.transfer,
            date: DateTime.now(),
          ),
        );

    expect((await repo.watchBudgets().first).single.spentMinor, 0);
  });

  group('общий бюджет месяца', () {
    late int account;
    late int food;

    setUp(() async {
      food = (await db.select(db.categories).get())
          .firstWhere((CategoryRow c) => c.type == EntryType.expense)
          .id;
      account = await db
          .into(db.accounts)
          .insert(
            AccountsCompanion.insert(
              name: 'Kaspi Gold',
              type: AccountType.card,
            ),
          );
    });

    Future<void> add(
      int amount,
      EntryType type, {
      DateTime? date,
      int? categoryId,
      TransactionStatus status = TransactionStatus.confirmed,
    }) => db
        .into(db.transactions)
        .insert(
          TransactionsCompanion.insert(
            accountId: account,
            categoryId: Value<int?>(categoryId),
            amountMinor: amount,
            type: type,
            date: date ?? DateTime.now(),
            transferAccountId: Value<int?>(
              type == EntryType.transfer ? account : null,
            ),
            status: Value<TransactionStatus>(status),
          ),
        );

    test(
      'без категории: все расходы месяца, без доходов и переводов',
      () async {
        final DateTime now = DateTime.now();
        await repo.saveOverallBudget(limitMinor: 30000000);
        await add(30000, EntryType.expense, categoryId: food);
        await add(12000, EntryType.expense); // без категории — тоже трата
        await add(4500000, EntryType.income);
        await add(70000, EntryType.transfer);
        await add(
          99999,
          EntryType.expense,
          date: DateTime(now.year, now.month - 1, 15),
        );
        await add(5000, EntryType.expense, status: TransactionStatus.draft);

        final BudgetProgress overall = (await repo.watchBudgets().first).single;
        expect(overall.isOverall, isTrue);
        expect(overall.categoryId, isNull);
        expect(overall.period, BudgetPeriod.month);
        expect(overall.limitMinor, 30000000);
        expect(overall.spentMinor, 42000);
      },
    );

    test('сохранить ещё раз — меняется лимит, общий бюджет один', () async {
      await repo.saveOverallBudget(limitMinor: 30000000);
      await repo.saveOverallBudget(limitMinor: 25000000);
      await repo.createBudget(
        categoryId: food,
        period: BudgetPeriod.month,
        limitMinor: 9000000,
      );

      final List<BudgetProgress> all = await repo.watchBudgets().first;
      expect(all.where((BudgetProgress b) => b.isOverall), hasLength(1));
      expect(
        all.firstWhere((BudgetProgress b) => b.isOverall).limitMinor,
        25000000,
      );
      expect(
        all.where((BudgetProgress b) => !b.isOverall).single.categoryId,
        food,
      );
    });
  });
}
