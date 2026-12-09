import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/accounts/domain/account.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late AccountsRepositoryImpl repo;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = AccountsRepositoryImpl(db);
  });
  tearDown(() => db.close());

  test('баланс = стартовый остаток + доходы − расходы', () async {
    final int accountId = await repo.createAccount(
      name: 'Kaspi Gold',
      type: AccountType.card,
      currency: 'KZT',
      initialBalanceMinor: 100000, // 1 000 ₸
    );

    await db
        .into(db.transactions)
        .insert(
          TransactionsCompanion.insert(
            accountId: accountId,
            amountMinor: 30000, // расход 300 ₸
            type: EntryType.expense,
            date: DateTime(2026, 6, 26),
          ),
        );
    await db
        .into(db.transactions)
        .insert(
          TransactionsCompanion.insert(
            accountId: accountId,
            amountMinor: 50000, // доход 500 ₸
            type: EntryType.income,
            date: DateTime(2026, 6, 26),
          ),
        );

    final List<Account> accounts = await repo.watchAccounts().first;
    expect(accounts.single.balanceMinor, 120000); // 1000 − 300 + 500 = 1200 ₸
  });

  test('архивный счёт не попадает в список', () async {
    final int id = await repo.createAccount(
      name: 'Старый',
      type: AccountType.cash,
      currency: 'KZT',
      initialBalanceMinor: 0,
    );
    await repo.archiveAccount(id);

    final List<Account> accounts = await repo.watchAccounts().first;
    expect(accounts, isEmpty);
  });

  test('перевод: со счёта −, на счёт +, общий итог не меняется', () async {
    final int gold = await repo.createAccount(
      name: 'Kaspi Gold',
      type: AccountType.card,
      currency: 'KZT',
      initialBalanceMinor: 100000, // 1 000 ₸
    );
    final int cash = await repo.createAccount(
      name: 'Наличные',
      type: AccountType.cash,
      currency: 'KZT',
      initialBalanceMinor: 20000, // 200 ₸
    );
    await db
        .into(db.transactions)
        .insert(
          TransactionsCompanion.insert(
            accountId: gold,
            transferAccountId: Value<int?>(cash),
            amountMinor: 30000, // перевод 300 ₸
            type: EntryType.transfer,
            date: DateTime(2026, 12, 4),
          ),
        );

    final Map<String, int> balances = <String, int>{
      for (final Account a in await repo.watchAccounts().first)
        a.name: a.balanceMinor,
    };
    expect(balances, <String, int>{'Kaspi Gold': 70000, 'Наличные': 50000});
  });

  test('черновик перевода баланс не меняет', () async {
    final int gold = await repo.createAccount(
      name: 'Kaspi Gold',
      type: AccountType.card,
      currency: 'KZT',
      initialBalanceMinor: 100000,
    );
    final int cash = await repo.createAccount(
      name: 'Наличные',
      type: AccountType.cash,
      currency: 'KZT',
      initialBalanceMinor: 0,
    );
    await db
        .into(db.transactions)
        .insert(
          TransactionsCompanion.insert(
            accountId: gold,
            transferAccountId: Value<int?>(cash),
            amountMinor: 30000,
            type: EntryType.transfer,
            date: DateTime(2026, 12, 4),
            status: const Value<TransactionStatus>(TransactionStatus.draft),
          ),
        );

    final List<Account> accounts = await repo.watchAccounts().first;
    expect(accounts.map((Account a) => a.balanceMinor), <int>[100000, 0]);
  });

  test(
    'архив: счёт уходит в архивные с балансом и восстанавливается',
    () async {
      final int id = await repo.createAccount(
        name: 'Старый',
        type: AccountType.cash,
        currency: 'KZT',
        initialBalanceMinor: 5000,
      );
      await repo.archiveAccount(id);

      final List<Account> archived = await repo.watchArchivedAccounts().first;
      expect(archived.single.name, 'Старый');
      expect(archived.single.isArchived, isTrue);
      expect(archived.single.balanceMinor, 5000);

      await repo.restoreAccount(id);
      expect(await repo.watchArchivedAccounts().first, isEmpty);
      expect((await repo.watchAccounts().first).single.id, id);
    },
  );

  test('findAccount находит и архивный счёт, правка сохраняется', () async {
    final int id = await repo.createAccount(
      name: 'Kaspi',
      type: AccountType.card,
      currency: 'KZT',
      initialBalanceMinor: 0,
    );
    await repo.archiveAccount(id);

    final Account found = (await repo.findAccount(id))!;
    expect(found.isArchived, isTrue);
    await repo.updateAccount(
      found.copyWith(name: 'Kaspi Gold', initialBalanceMinor: 700),
    );

    final Account edited = (await repo.findAccount(id))!;
    expect(edited.name, 'Kaspi Gold');
    expect(edited.balanceMinor, 700);
    expect(edited.isArchived, isTrue);
    expect(await repo.findAccount(999), isNull);
  });

  test('последние 4 цифры: создать, поправить, найти среди активных', () async {
    final int freedom = await repo.createAccount(
      name: 'Freedom',
      type: AccountType.card,
      currency: 'KZT',
      initialBalanceMinor: 0,
      lastDigits: '1707',
    );
    expect((await repo.findAccount(freedom))!.lastDigits, '1707');
    expect((await repo.findByLastDigits('1707'))?.id, freedom);
    expect(await repo.findByLastDigits('2968'), isNull);

    final Account a = (await repo.findAccount(freedom))!;
    await repo.updateAccount(a.copyWith(lastDigits: '2968'));
    expect((await repo.findByLastDigits('2968'))?.id, freedom);
    expect(await repo.findByLastDigits('1707'), isNull);

    await repo.archiveAccount(freedom);
    expect(await repo.findByLastDigits('2968'), isNull);
  });
}
