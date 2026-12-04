import 'package:aqsha/core/calendar/calendar_month.dart';
import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/accounts/domain/account.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/categories/domain/category.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/bulk_edit_transactions.dart';
import 'package:aqsha/features/transactions/domain/transaction.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:aqsha/features/transactions/presentation/cubit/transactions_cubit.dart';
import 'package:aqsha/features/transactions/presentation/cubit/transactions_state.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late TransactionsRepositoryImpl tx;
  late int gold;
  late int cash;
  late int a;
  late int b;
  late int c;
  late int november;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    tx = TransactionsRepositoryImpl(db);
    final AccountsRepositoryImpl accounts = AccountsRepositoryImpl(db);
    Future<int> account(String name) => accounts.createAccount(
      name: name,
      type: AccountType.card,
      currency: 'KZT',
      initialBalanceMinor: 0,
    );
    gold = await account('Kaspi Gold');
    cash = await account('Наличные');
    Future<int> spend(DateTime date) => tx.createTransaction(
      accountId: gold,
      amountMinor: 100,
      type: EntryType.expense,
      date: date,
    );
    a = await spend(DateTime(2026, 12, 4, 18));
    b = await spend(DateTime(2026, 12, 4, 9));
    c = await spend(DateTime(2026, 12, 3, 12));
    november = await spend(DateTime(2026, 11, 30, 23));
  });
  tearDown(() => db.close());

  TransactionsCubit cubit() => TransactionsCubit(
    tx,
    BulkEditTransactions(tx),
    AccountsRepositoryImpl(db),
    CategoriesRepositoryImpl(db),
    clock: () => DateTime(2026, 12, 4, 14),
  );

  Matcher selected(Set<int> ids) => isA<TransactionsLoaded>().having(
    (TransactionsLoaded s) => s.selected,
    'выбрано',
    ids,
  );

  Future<TransactionsCubit> loaded() async {
    final TransactionsCubit cubit_ = cubit();
    await cubit_.stream.first;
    return cubit_;
  }

  Matcher month(CalendarMonth m, List<int> ids) => isA<TransactionsLoaded>()
      .having((TransactionsLoaded s) => s.month, 'месяц', m)
      .having(
        (TransactionsLoaded s) => s.items.map((TransactionListItem i) => i.id),
        'записи',
        ids,
      )
      .having((TransactionsLoaded s) => s.selected, 'выбрано', isEmpty);

  test('сначала — текущий месяц и только его записи', () async {
    final TransactionsCubit cub = cubit();
    await expectLater(
      cub.stream,
      emits(month(const CalendarMonth(2026, 12), <int>[a, b, c])),
    );
    expect(cub.currentMonth, const CalendarMonth(2026, 12));
    await cub.close();
  });

  test('другой месяц — его записи; выбор снимается', () async {
    final TransactionsCubit cub = await loaded();
    cub.toggle(a);
    final Future<void> states = expectLater(
      cub.stream,
      emitsInOrder(<Matcher>[
        isA<TransactionsLoading>().having(
          (TransactionsLoading s) => s.month,
          'месяц',
          const CalendarMonth(2026, 11),
        ),
        month(const CalendarMonth(2026, 11), <int>[november]),
      ]),
    );
    cub.showMonth(const CalendarMonth(2026, 11));
    await states;
    await cub.close();
  });

  test('будущий месяц недоступен, тот же месяц — без перезагрузки', () async {
    final TransactionsCubit cub = await loaded();
    final Future<void> states = expectLater(
      cub.stream,
      emitsInOrder(<Matcher>[
        isA<TransactionsLoading>(),
        month(const CalendarMonth(2026, 11), <int>[november]),
      ]),
    );
    cub
      ..showMonth(const CalendarMonth(2027, 1))
      ..showMonth(const CalendarMonth(2026, 12))
      ..showMonth(const CalendarMonth(2026, 11));
    await states;
    await cub.close();
  });

  test(
    'долгий тап выбирает, повторный тап снимает — режим кончается',
    () async {
      final TransactionsCubit cub = await loaded();
      final Future<void> states = expectLater(
        cub.stream,
        emitsInOrder(<Matcher>[
          selected(<int>{a}),
          selected(<int>{a, c}),
          selected(<int>{c}),
          selected(<int>{}),
        ]),
      );
      cub
        ..toggle(a)
        ..toggle(c)
        ..toggle(a)
        ..toggle(c);
      await states;
      await cub.close();
    },
  );

  test('выбрать весь день; повторно — снять день', () async {
    final TransactionsCubit cub = await loaded();
    final Future<void> states = expectLater(
      cub.stream,
      emitsInOrder(<Matcher>[
        selected(<int>{c}),
        selected(<int>{c, a, b}),
        selected(<int>{c}),
      ]),
    );
    cub
      ..toggle(c)
      ..toggleDay(DateTime(2026, 12, 4))
      ..toggleDay(DateTime(2026, 12, 4));
    await states;
    await cub.close();
  });

  test('удалить выбранные, «Отменить» возвращает их', () async {
    final TransactionsCubit cub = await loaded();
    cub
      ..toggle(a)
      ..toggle(b);
    final Future<void> states = expectLater(
      cub.stream,
      emitsInOrder(<Matcher>[
        selected(<int>{}),
        isA<TransactionsLoaded>().having(
          (TransactionsLoaded s) =>
              s.items.map((TransactionListItem i) => i.id),
          'лента',
          <int>[c],
        ),
      ]),
    );
    final List<Transaction> deleted = await cub.deleteSelected();
    await states;

    await cub.undoDelete(deleted);
    expect(
      (await tx
              .watchTransactionsBetween(DateTime(2026, 12), DateTime(2027))
              .first)
          .map((TransactionListItem i) => i.id),
      <int>[a, b, c],
    );
    await cub.close();
  });

  test('сменить счёт выбранным, выбор снимается', () async {
    final TransactionsCubit cub = await loaded();
    cub
      ..toggle(a)
      ..toggle(c);
    final Future<void> states = expectLater(
      cub.stream,
      emitsInOrder(<Matcher>[selected(<int>{})]),
    );
    expect((await cub.accountOptions()).map((Account x) => x.id), <int>[
      gold,
      cash,
    ]);
    await cub.setAccountForSelected(cash);
    await states;
    expect(
      <int>[
        for (final int id in <int>[a, b, c]) (await tx.findById(id))!.accountId,
      ],
      <int>[cash, gold, cash],
    );
    await cub.close();
  });

  test('сменить категорию: варианты — категории типа выбранных', () async {
    final TransactionsCubit cub = await loaded();
    cub.toggle(b);
    final List<Category> options = await cub.categoryOptions();
    expect(options.every((Category x) => x.type == EntryType.expense), isTrue);

    final Category cafe = options.firstWhere(
      (Category x) => x.nameRu == 'Кафе и рестораны',
    );
    await cub.setCategoryForSelected(cafe);
    expect((await tx.findById(b))!.categoryId, cafe.id);
    expect((cub.state as TransactionsLoaded).selected, isEmpty);
    await cub.close();
  });

  test('операция ушла из ленты — уходит и из выбора', () async {
    final TransactionsCubit cub = await loaded();
    cub
      ..toggle(a)
      ..toggle(b);
    final Future<void> states = expectLater(
      cub.stream,
      emitsThrough(selected(<int>{b})),
    );
    await tx.deleteTransaction(a);
    await states;
    await cub.close();
  });

  test(
    '«Все» выбирает всю ленту, повторно — снимает; сумма выбранного',
    () async {
      final TransactionsCubit cub = await loaded();
      final Future<void> states = expectLater(
        cub.stream,
        emitsInOrder(<Matcher>[
          selected(<int>{a, b, c}),
          selected(<int>{}),
        ]),
      );
      cub.selectAll();
      expect((cub.state as TransactionsLoaded).selectedNetMinor, -300);
      cub.selectAll();
      await states;
      await cub.close();
    },
  );
}
