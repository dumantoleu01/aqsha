import 'package:aqsha/core/calendar/calendar_month.dart';
import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/accounts/domain/account.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/bulk_edit_transactions.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:aqsha/features/transactions/presentation/cubit/transactions_cubit.dart';
import 'package:aqsha/features/transactions/presentation/cubit/transactions_state.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// «Операции» по выбранным счетам: лента, итоги и остаток только по ним.
void main() {
  late AppDatabase db;
  late TransactionsRepositoryImpl tx;
  late AccountsRepositoryImpl accounts;
  late int gold;
  late int cash;
  late int coffee;
  late int salary;
  late int toGold;
  late int market;
  late int november;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    tx = TransactionsRepositoryImpl(db);
    accounts = AccountsRepositoryImpl(db);
    gold = await accounts.createAccount(
      name: 'Kaspi',
      type: AccountType.card,
      currency: 'KZT',
      initialBalanceMinor: 100000,
    );
    cash = await accounts.createAccount(
      name: 'Наличные',
      type: AccountType.cash,
      currency: 'KZT',
      initialBalanceMinor: 0,
    );
    Future<int> add(
      int account,
      int minor,
      EntryType type,
      DateTime date, {
      int? to,
    }) => tx.createTransaction(
      accountId: account,
      amountMinor: minor,
      type: type,
      date: date,
      transferAccountId: to,
    );
    coffee = await add(gold, 1500, EntryType.expense, DateTime(2026, 12, 4, 9));
    salary = await add(cash, 50000, EntryType.income, DateTime(2026, 12, 3));
    toGold = await add(
      cash,
      20000,
      EntryType.transfer,
      DateTime(2026, 12, 2),
      to: gold,
    );
    market = await add(cash, 3000, EntryType.expense, DateTime(2026, 12, 1));
    november = await add(gold, 700, EntryType.expense, DateTime(2026, 11, 20));
  });
  tearDown(() => db.close());

  Future<TransactionsCubit> loaded() async {
    final TransactionsCubit cubit = TransactionsCubit(
      tx,
      BulkEditTransactions(tx),
      accounts,
      CategoriesRepositoryImpl(db),
      clock: () => DateTime(2026, 12, 4, 14),
    );
    await cubit.stream.first;
    return cubit;
  }

  Matcher ledger(CalendarMonth month, List<int> ids, List<int> filter) =>
      isA<TransactionsLoaded>()
          .having((TransactionsLoaded s) => s.month, 'месяц', month)
          .having(
            (TransactionsLoaded s) =>
                s.items.map((TransactionListItem i) => i.id),
            'записи',
            ids,
          )
          .having((TransactionsLoaded s) => s.accountIds, 'счета', filter);

  test('сначала — все счета, без фильтра', () async {
    final TransactionsCubit cubit = await loaded();
    expect(
      cubit.state,
      ledger(const CalendarMonth(2026, 12), <int>[
        coffee,
        salary,
        toGold,
        market,
      ], <int>[]),
    );
    expect(cubit.state.accounts, isEmpty);
    await cubit.close();
  });

  test('выбрал счёт — его записи и переводы на него, остаток', () async {
    final TransactionsCubit cubit = await loaded();
    final Future<void> states = expectLater(
      cubit.stream,
      emitsInOrder(<Matcher>[
        isA<TransactionsLoading>().having(
          (TransactionsLoading s) => s.accountIds,
          'счета',
          <int>{gold},
        ),
        ledger(
          const CalendarMonth(2026, 12),
          <int>[coffee, toGold],
          <int>[gold],
        ),
      ]),
    );
    await cubit.filterAccounts(<int>{gold});
    await states;
    final TransactionsState s = cubit.state;
    expect(s.accounts.map((Account a) => a.name), <String>['Kaspi']);
    // 1 000 начальный − 15 кофе − 7 ноябрь + 200 перевод = 1 178 ₸.
    expect(s.accountsBalanceMinor, 117800);
    expect((s as TransactionsLoaded).totals.expenseMinor, 1500);
    expect(s.totals.incomeMinor, 0);
    await cubit.close();
  });

  test('фильтр остаётся при смене месяца', () async {
    final TransactionsCubit cubit = await loaded();
    await cubit.filterAccounts(<int>{gold});
    await cubit.stream.firstWhere(
      (TransactionsState s) => s is TransactionsLoaded,
    );
    final Future<void> states = expectLater(
      cubit.stream,
      emitsInOrder(<Matcher>[
        isA<TransactionsLoading>(),
        ledger(const CalendarMonth(2026, 11), <int>[november], <int>[gold]),
      ]),
    );
    cubit.showMonth(const CalendarMonth(2026, 11));
    await states;
    await cubit.close();
  });

  test('несколько счетов; «Все счета» — снова всё', () async {
    final TransactionsCubit cubit = await loaded();
    await cubit.filterAccounts(<int>{cash});
    await cubit.stream.firstWhere(
      (TransactionsState s) => s is TransactionsLoaded,
    );
    expect(
      cubit.state,
      ledger(
        const CalendarMonth(2026, 12),
        <int>[salary, toGold, market],
        <int>[cash],
      ),
    );
    await cubit.filterAccounts(<int>{cash, gold});
    await cubit.stream.firstWhere(
      (TransactionsState s) => s is TransactionsLoaded,
    );
    expect(cubit.state.accountsBalanceMinor, 117800 + 50000 - 20000 - 3000);
    final Future<void> all = expectLater(
      cubit.stream,
      emitsThrough(
        ledger(const CalendarMonth(2026, 12), <int>[
          coffee,
          salary,
          toGold,
          market,
        ], <int>[]),
      ),
    );
    await cubit.filterAccounts(<int>{});
    await all;
    await cubit.close();
  });

  test('тот же набор счетов — без перезагрузки', () async {
    final TransactionsCubit cubit = await loaded();
    await cubit.filterAccounts(<int>{gold});
    await cubit.stream.firstWhere(
      (TransactionsState s) => s is TransactionsLoaded,
    );
    final List<TransactionsState> later = <TransactionsState>[];
    final sub = cubit.stream.listen(later.add);
    await cubit.filterAccounts(<int>{gold});
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(later, isEmpty);
    await sub.cancel();
    await cubit.close();
  });

  test('новая запись по счёту — лента и остаток обновляются', () async {
    final TransactionsCubit cubit = await loaded();
    await cubit.filterAccounts(<int>{gold});
    await cubit.stream.firstWhere(
      (TransactionsState s) => s is TransactionsLoaded,
    );
    final int taxi = await tx.createTransaction(
      accountId: gold,
      amountMinor: 1000,
      type: EntryType.expense,
      date: DateTime(2026, 12, 4, 12),
    );
    await cubit.stream.firstWhere(
      (TransactionsState s) =>
          s is TransactionsLoaded &&
          s.items.any((TransactionListItem i) => i.id == taxi),
    );
    expect(cubit.state.accountsBalanceMinor, 116800);
    await cubit.close();
  });
}
