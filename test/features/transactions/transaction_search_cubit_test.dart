import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/accounts/domain/account.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/ledger_month.dart';
import 'package:aqsha/features/transactions/domain/transaction_filter.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:aqsha/features/transactions/presentation/cubit/transaction_search_cubit.dart';
import 'package:aqsha/features/transactions/presentation/cubit/transaction_search_state.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late TransactionsRepositoryImpl tx;
  late int taxiDec;
  late int taxiNov;
  late int salary;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    tx = TransactionsRepositoryImpl(db);
    final int gold = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card),
        );
    Future<int> add(DateTime date, int tenge, String note, EntryType type) =>
        tx.createTransaction(
          accountId: gold,
          amountMinor: tenge * 100,
          type: type,
          date: date,
          note: note,
        );
    taxiDec = await add(
      DateTime(2026, 12, 17),
      1890,
      'такси',
      EntryType.expense,
    );
    taxiNov = await add(
      DateTime(2026, 11, 28),
      1650,
      'такси',
      EntryType.expense,
    );
    salary = await add(
      DateTime(2026, 12, 16),
      450000,
      'аванс',
      EntryType.income,
    );
  });
  tearDown(() => db.close());

  Future<TransactionSearchCubit> ready() async {
    final TransactionSearchCubit c = TransactionSearchCubit(
      tx,
      AccountsRepositoryImpl(db),
      CategoriesRepositoryImpl(db),
      debounce: const Duration(milliseconds: 40),
    );
    // Счета и категории для фильтров.
    await c.stream.first;
    return c;
  }

  Matcher typed(String text, {List<int>? found}) =>
      isA<TransactionSearchState>()
          .having((TransactionSearchState s) => s.filter.text, 'текст', text)
          .having(
            (TransactionSearchState s) =>
                s.results?.map((TransactionListItem i) => i.id).toList(),
            'найдено',
            found,
          );

  test('варианты фильтров: счета и категории', () async {
    final TransactionSearchCubit c = await ready();
    expect(c.state.accounts.map((Account a) => a.name), <String>['Kaspi']);
    expect(c.state.categories, isNotEmpty);
    await c.close();
  });

  test('быстрый ввод — один запрос после паузы, по всем месяцам', () async {
    final TransactionSearchCubit c = await ready();
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        typed('т'),
        typed('так'),
        typed('такси'),
        typed('такси', found: <int>[taxiDec, taxiNov]),
      ]),
    );
    c
      ..setText('т')
      ..setText('так')
      ..setText('такси');
    await states;

    final TransactionSearchState s = c.state;
    expect(s.groups.map((LedgerMonthGroup g) => g.month.month), <int>[12, 11]);
    expect((s.found, s.netMinor), (2, -354000));
    await c.close();
  });

  test('фильтр применяется сразу; пустой поиск — ничего не ищем', () async {
    final TransactionSearchCubit c = await ready();
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        isA<TransactionSearchState>().having(
          (TransactionSearchState s) => s.filter.types,
          'тип',
          <EntryType>{EntryType.income},
        ),
        isA<TransactionSearchState>().having(
          (TransactionSearchState s) =>
              s.results?.map((TransactionListItem i) => i.id),
          'найдено',
          <int>[salary],
        ),
        isA<TransactionSearchState>()
            .having(
              (TransactionSearchState s) => s.filter.isEmpty,
              'пусто',
              true,
            )
            .having((TransactionSearchState s) => s.results, 'найдено', isNull),
      ]),
    );
    c.setTypes(<EntryType>{EntryType.income});
    await c.stream.firstWhere((TransactionSearchState s) => s.results != null);
    c.setTypes(<EntryType>{});
    await states;
    await c.close();
  });

  test('открыт с готовым фильтром (из «Отчётов») — ищет сразу', () async {
    final TransactionSearchCubit c = await ready();
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        isA<TransactionSearchState>()
            .having(
              (TransactionSearchState s) => s.filter.isEmpty,
              'пусто',
              false,
            )
            .having((TransactionSearchState s) => s.hasPeriod, 'период', true),
        isA<TransactionSearchState>().having(
          (TransactionSearchState s) =>
              s.results?.map((TransactionListItem i) => i.id),
          'найдено',
          <int>[taxiDec],
        ),
      ]),
    );
    c.open(
      TransactionFilter(
        types: const <EntryType>{EntryType.expense},
        from: DateTime(2026, 12),
        to: DateTime(2027),
      ),
    );
    await states;
    await c.close();
  });

  test('убрать период — снова по всем месяцам', () async {
    final TransactionSearchCubit c = await ready();
    c.open(
      TransactionFilter(
        types: const <EntryType>{EntryType.expense},
        from: DateTime(2026, 12),
        to: DateTime(2027),
      ),
    );
    await c.stream.firstWhere((TransactionSearchState s) => s.results != null);
    c.clearPeriod();
    final TransactionSearchState s = await c.stream.firstWhere(
      (TransactionSearchState s) => s.results?.length == 2,
    );
    expect(s.hasPeriod, isFalse);
    await c.close();
  });

  test('свой период: дни включительно', () async {
    final TransactionSearchCubit c = await ready();
    c.setPeriod(DateTime(2026, 11, 28), DateTime(2026, 12, 16));
    final TransactionSearchState s = await c.stream.firstWhere(
      (TransactionSearchState s) => s.results != null,
    );
    expect(s.filter.from, DateTime(2026, 11, 28));
    expect(s.filter.to, DateTime(2026, 12, 17));
    expect(s.results!.map((TransactionListItem i) => i.id), <int>[
      salary,
      taxiNov,
    ]);
    await c.close();
  });
}
