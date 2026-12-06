import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/accounts/domain/account.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/categories/domain/category.dart';
import 'package:aqsha/features/merchant_rules/data/merchant_rules_repository_impl.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/transaction.dart';
import 'package:aqsha/features/transactions/domain/transaction_input.dart';
import 'package:aqsha/features/transactions/presentation/cubit/transaction_form_cubit.dart';
import 'package:aqsha/features/transactions/presentation/cubit/transaction_form_state.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late TransactionsRepositoryImpl tx;
  late AccountsRepositoryImpl accounts;
  late CategoriesRepositoryImpl categories;
  late MerchantRulesRepositoryImpl rules;
  late int gold;
  late int cash;
  late int food;
  final DateTime now = DateTime(2026, 12, 4, 14, 30);

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    tx = TransactionsRepositoryImpl(db);
    accounts = AccountsRepositoryImpl(db);
    categories = CategoriesRepositoryImpl(db);
    rules = MerchantRulesRepositoryImpl(db);
    Future<int> account(String name) => accounts.createAccount(
      name: name,
      type: AccountType.card,
      currency: 'KZT',
      initialBalanceMinor: 0,
    );
    gold = await account('Kaspi Gold');
    cash = await account('Наличные');
    food = (await categories.watchCategories(type: EntryType.expense).first)
        .firstWhere((Category c) => c.nameRu == 'Продукты')
        .id;
  });
  tearDown(() => db.close());

  TransactionFormCubit cubit() =>
      TransactionFormCubit(tx, accounts, categories, rules, clock: () => now);

  Matcher ready(Matcher input, {TransactionInputError? error}) =>
      isA<TransactionFormReady>()
          .having((TransactionFormReady s) => s.input, 'input', input)
          .having((TransactionFormReady s) => s.error, 'error', error);

  Matcher inputOf(EntryType type, int? account, {int? to, int? category}) =>
      isA<TransactionInput>().having(
        (TransactionInput i) =>
            (i.type, i.accountId, i.transferAccountId, i.categoryId),
        'тип, счёт, на счёт, категория',
        (type, account, to, category),
      );

  Future<List<Transaction>> saved() async => <Transaction>[
    for (final TransactionRow r in await db.select(db.transactions).get())
      (await tx.findById(r.id))!,
  ];

  test('новая: расход, первый счёт, дата — сейчас', () async {
    final TransactionFormCubit c = cubit();
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[ready(inputOf(EntryType.expense, gold))]),
    );
    await c.load();
    await states;
    final TransactionFormReady s = c.state as TransactionFormReady;
    expect(s.input.date, now);
    expect(s.isEditing, isFalse);
    await c.close();
  });

  test('перевод: счёт-получатель — другой счёт, категории нет', () async {
    final TransactionFormCubit c = cubit();
    await c.load();
    c.setCategory(food);
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        ready(inputOf(EntryType.transfer, gold, to: cash)),
        // Тот же счёт, что и получатель, → счета меняются местами.
        ready(inputOf(EntryType.transfer, cash, to: gold)),
      ]),
    );
    c.setType(EntryType.transfer);
    c.setAccount(cash);
    await states;
    await c.close();
  });

  test('сумма не введена → ошибка, ничего не сохранено', () async {
    final TransactionFormCubit c = cubit();
    await c.load();
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        ready(
          inputOf(EntryType.expense, gold),
          error: TransactionInputError.amount,
        ),
      ]),
    );
    await c.save(amountText: ' ', note: '');
    await states;
    expect(await saved(), isEmpty);
    await c.close();
  });

  test('сохранение новой записи задним числом', () async {
    final TransactionFormCubit c = cubit();
    await c.load();
    c
      ..setCategory(food)
      ..setDay(DateTime(2026, 11, 28));
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        isA<TransactionFormReady>().having(
          (TransactionFormReady s) => s.saving,
          'saving',
          isTrue,
        ),
        isA<TransactionFormDone>(),
      ]),
    );
    await c.save(amountText: '3 500', note: ' обед ');
    await states;

    final Transaction t = (await saved()).single;
    expect(
      (t.accountId, t.categoryId, t.amountMinor, t.note, t.type),
      (gold, food, 350000, 'обед', EntryType.expense),
    );
    expect(t.date, DateTime(2026, 11, 28, 14, 30));
    await c.close();
  });

  test('новая запись: «готово» несёт тип, сумму, заметку и категорию', () async {
    final TransactionFormCubit c = cubit();
    await c.load();
    c.setCategory(food);
    final Future<void> done = expectLater(
      c.stream,
      emitsThrough(
        isA<TransactionFormDone>().having(
          (TransactionFormDone d) => (
            d.saved?.type,
            d.saved?.amountMinor,
            d.saved?.note,
            d.saved?.category?.id,
          ),
          'saved',
          (EntryType.expense, 250000, 'кофе', food),
        ),
      ),
    );
    await c.save(amountText: '2500', note: 'кофе');
    await done;
    await c.close();
  });

  test('правка и удаление — «готово» без записи для «Записано»', () async {
    final int id = await tx.createTransaction(
      accountId: gold,
      categoryId: food,
      amountMinor: 100000,
      type: EntryType.expense,
      date: DateTime(2026, 12, 1, 9),
    );
    final TransactionFormCubit c = cubit();
    await c.load(transactionId: id);
    final Future<void> done = expectLater(
      c.stream,
      emitsThrough(
        isA<TransactionFormDone>().having(
          (TransactionFormDone d) => d.saved,
          'saved',
          isNull,
        ),
      ),
    );
    await c.save(amountText: '1200', note: '');
    await done;
    await c.close();
  });

  test(
    'правка: поля предзаполнены, архивный счёт операции — в выборе',
    () async {
      final int id = await tx.createTransaction(
        accountId: cash,
        categoryId: food,
        amountMinor: 420000,
        type: EntryType.expense,
        date: DateTime(2026, 12, 1, 9),
        note: 'рынок',
      );
      await accounts.archiveAccount(cash);
      await accounts.archiveAccount(
        await accounts.createAccount(
          name: 'Старая',
          type: AccountType.cash,
          currency: 'KZT',
          initialBalanceMinor: 0,
        ),
      );

      final TransactionFormCubit c = cubit();
      final Future<void> states = expectLater(
        c.stream,
        emitsInOrder(<Matcher>[
          ready(inputOf(EntryType.expense, cash, category: food)),
        ]),
      );
      await c.load(transactionId: id);
      await states;
      final TransactionFormReady s = c.state as TransactionFormReady;
      expect(s.isEditing, isTrue);
      expect(s.input.amountMinor, 420000);
      expect(s.accounts.map((Account a) => a.name), <String>[
        'Kaspi Gold',
        'Наличные',
      ]);
      await c.close();
    },
  );

  test('правка автозаписи сохраняет источник и хэш', () async {
    final int id = await tx.createTransaction(
      accountId: gold,
      categoryId: food,
      amountMinor: 100,
      type: EntryType.expense,
      date: DateTime(2026, 12, 3),
      merchant: 'MAGNUM',
      importHash: 'cap:A',
      source: TransactionSource.walletPay,
    );
    final TransactionFormCubit c = cubit();
    await c.load(transactionId: id);

    final Future<void> states = expectLater(
      c.stream,
      emitsThrough(isA<TransactionFormDone>()),
    );
    await c.save(amountText: '1250', note: '');
    await states;

    final Transaction t = (await saved()).single;
    expect((t.amountMinor, t.merchant), (125000, 'MAGNUM'));
    expect((t.source, t.importHash), (TransactionSource.walletPay, 'cap:A'));
    await c.close();
  });

  test('удаление операции', () async {
    final int id = await tx.createTransaction(
      accountId: gold,
      amountMinor: 100,
      type: EntryType.income,
      date: DateTime(2026, 12, 3),
    );
    final TransactionFormCubit c = cubit();
    await c.load(transactionId: id);

    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[isA<TransactionFormDone>()]),
    );
    await c.delete();
    await states;
    expect(await saved(), isEmpty);
    await c.close();
  });

  test('операция удалена, пока форма открывалась → notFound', () async {
    final TransactionFormCubit c = cubit();
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[isA<TransactionFormNotFound>()]),
    );
    await c.load(transactionId: 404);
    await states;
    await c.close();
  });

  test(
    'остатки «после»: правка перевода не считает старую сумму дважды',
    () async {
      // Было: Kaspi Gold 0 → перевод 300 ₸ на «Наличные».
      final int id = await tx.createTransaction(
        accountId: gold,
        transferAccountId: cash,
        amountMinor: 30000,
        type: EntryType.transfer,
        date: DateTime(2026, 12, 3),
      );
      final TransactionFormCubit c = cubit();
      await c.load(transactionId: id);
      TransactionFormReady s = c.state as TransactionFormReady;
      expect((s.balanceAfter(gold), s.balanceAfter(cash)), (-30000, 30000));

      c.setAmountText('500');
      s = c.state as TransactionFormReady;
      expect((s.balanceAfter(gold), s.balanceAfter(cash)), (-50000, 50000));
      await c.close();
    },
  );
}
