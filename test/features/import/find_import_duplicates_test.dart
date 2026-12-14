import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/import/domain/find_import_duplicates.dart';
import 'package:aqsha/features/import/domain/parsed_entry.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late TransactionsRepositoryImpl repo;
  late FindImportDuplicates finder;
  late int accountId;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = TransactionsRepositoryImpl(db);
    finder = FindImportDuplicates(repo);
    accountId = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card),
        );
  });
  tearDown(() => db.close());

  /// Номера строк-дублей.
  Future<Set<int>> find(
    List<ParsedEntry> entries, {
    List<int?> accounts = const <int?>[],
  }) async => (await finder(entries, accounts: accounts)).rows;

  Future<void> auto(
    DateTime date, {
    int amount = 350000,
    EntryType type = EntryType.expense,
    TransactionSource source = TransactionSource.walletPay,
  }) => repo.createTransaction(
    accountId: accountId,
    amountMinor: amount,
    type: type,
    date: date,
    source: source,
    status: TransactionStatus.draft,
  );

  ParsedEntry row(
    DateTime date, {
    int amount = 350000,
    EntryType type = EntryType.expense,
  }) => ParsedEntry(
    date: date,
    amountMinor: amount,
    type: type,
    description: 'MAGNUM',
  );

  test(
    'автозапись с той же суммой и типом в пределах ±1 дня → дубль',
    () async {
      await auto(DateTime(2026, 12, 3, 23, 50));
      expect(await find(<ParsedEntry>[row(DateTime(2026, 12, 4))]), <int>{0});
      expect(await find(<ParsedEntry>[row(DateTime(2026, 12, 2))]), <int>{0});
    },
  );

  test('дальше дня, другая сумма или другой тип → не дубль', () async {
    await auto(DateTime(2026, 12, 3, 14));
    expect(
      await find(<ParsedEntry>[
        row(DateTime(2026, 12, 5)),
        row(DateTime(2026, 12, 3), amount: 350001),
        row(DateTime(2026, 12, 3), type: EntryType.income),
      ]),
      isEmpty,
    );
  });

  test(
    'без счёта строки сверяются только автозаписи (autoPush, walletPay)',
    () async {
      await auto(DateTime(2026, 12, 3), source: TransactionSource.manual);
      await auto(
        DateTime(2026, 12, 3),
        amount: 1000,
        source: TransactionSource.autoPush,
      );
      expect(
        await find(<ParsedEntry>[
          row(DateTime(2026, 12, 3)),
          row(DateTime(2026, 12, 3), amount: 1000),
        ]),
        <int>{1},
      );
    },
  );

  test('одна автозапись закрывает только одну строку выписки', () async {
    await auto(DateTime(2026, 12, 3, 9));
    expect(
      await find(<ParsedEntry>[
        row(DateTime(2026, 12, 3)),
        row(DateTime(2026, 12, 3)),
      ]),
      <int>{0},
    );
  });

  test('повторный импорт той же строки ловится по хэшу', () async {
    final ParsedEntry e = row(DateTime(2026, 6, 1), amount: 777);
    await repo.createTransaction(
      accountId: accountId,
      amountMinor: e.amountMinor,
      type: e.type,
      date: e.date,
      importHash: e.importHash,
      source: TransactionSource.import,
    );
    expect(await find(<ParsedEntry>[e]), <int>{0});
  });

  test(
    'перевод из автозаписи закрывает расход выписки: та же сумма, ±1 день',
    () async {
      // Пуш «Перевод на депозит» записался тратой, его поправили на перевод:
      // в выписке это всё равно списание со счёта.
      await auto(DateTime(2026, 12, 3, 23, 50), type: EntryType.transfer);
      expect(await find(<ParsedEntry>[row(DateTime(2026, 12, 4))]), <int>{0});
      expect(
        await find(<ParsedEntry>[row(DateTime(2026, 12, 3), amount: 350001)]),
        isEmpty,
      );
    },
  );

  test(
    'без счёта строки: перевод не закрывает доход, ручной — ничего',
    () async {
      await auto(DateTime(2026, 12, 3, 14), type: EntryType.transfer);
      await auto(
        DateTime(2026, 12, 3, 15),
        amount: 1000,
        type: EntryType.transfer,
        source: TransactionSource.manual,
      );
      expect(
        await find(<ParsedEntry>[
          row(DateTime(2026, 12, 3), type: EntryType.income),
          row(DateTime(2026, 12, 3), amount: 1000),
        ]),
        isEmpty,
      );
    },
  );

  group('ручная запись своего счёта закрывает строку', () {
    late int other;

    setUp(() async {
      other = await db
          .into(db.accounts)
          .insert(
            AccountsCompanion.insert(name: 'Наличные', type: AccountType.cash),
          );
    });

    Future<void> manual(
      int account, {
      int day = 3,
      int amount = 350000,
      EntryType type = EntryType.expense,
    }) => repo.createTransaction(
      accountId: account,
      amountMinor: amount,
      type: type,
      date: DateTime(2026, 12, day, 12),
      source: TransactionSource.manual,
    );

    test('расход и доход: та же сумма и тип, ±1 день', () async {
      await manual(accountId);
      await manual(accountId, amount: 1000, type: EntryType.income);
      expect(
        await find(
          <ParsedEntry>[
            row(DateTime(2026, 12, 4)),
            row(DateTime(2026, 12, 2), amount: 1000, type: EntryType.income),
          ],
          accounts: <int?>[accountId, accountId],
        ),
        <int>{0, 1},
      );
    });

    test('другой счёт, сумма, тип или дальше дня — нет', () async {
      await manual(other);
      await manual(accountId, amount: 2000);
      await manual(accountId, amount: 3000, type: EntryType.income);
      await manual(accountId, amount: 4000, day: 1);
      expect(
        await find(
          <ParsedEntry>[
            row(DateTime(2026, 12, 3)),
            row(DateTime(2026, 12, 3), amount: 2001),
            row(DateTime(2026, 12, 3), amount: 3000),
            row(DateTime(2026, 12, 3), amount: 4000),
          ],
          accounts: <int?>[accountId, accountId, accountId, accountId],
        ),
        isEmpty,
      );
    });

    test('одна ручная запись — одна строка', () async {
      await manual(accountId);
      expect(
        await find(
          <ParsedEntry>[row(DateTime(2026, 12, 3)), row(DateTime(2026, 12, 3))],
          accounts: <int?>[accountId, accountId],
        ),
        <int>{0},
      );
    });
  });

  group('перевод своего счёта закрывает строку', () {
    late int other;

    setUp(() async {
      other = await db
          .into(db.accounts)
          .insert(
            AccountsCompanion.insert(name: 'Freedom', type: AccountType.card),
          );
    });

    Future<void> transfer(int from, int to, {int day = 3}) =>
        repo.createTransaction(
          accountId: from,
          transferAccountId: to,
          amountMinor: 350000,
          type: EntryType.transfer,
          date: DateTime(2026, 12, day, 12),
          source: TransactionSource.manual,
        );

    test('списание — перевод с этого счёта, пополнение — на него', () async {
      await transfer(accountId, other);
      await transfer(other, accountId, day: 4);
      expect(
        await find(
          <ParsedEntry>[
            row(DateTime(2026, 12, 3)),
            row(DateTime(2026, 12, 5), type: EntryType.income),
          ],
          accounts: <int?>[accountId, accountId],
        ),
        <int>{0, 1},
      );
    });

    test('чужой счёт, другое направление, дальше дня — нет', () async {
      await transfer(other, accountId);
      expect(
        await find(
          <ParsedEntry>[
            row(DateTime(2026, 12, 3)),
            row(DateTime(2026, 12, 3), type: EntryType.income),
            row(DateTime(2026, 12, 5), type: EntryType.income),
          ],
          accounts: <int?>[accountId, other, accountId],
        ),
        isEmpty,
      );
    });

    test('один перевод — одна строка', () async {
      await transfer(other, accountId);
      expect(
        await find(
          <ParsedEntry>[
            row(DateTime(2026, 12, 3), type: EntryType.income),
            row(DateTime(2026, 12, 3), type: EntryType.income),
          ],
          accounts: <int?>[accountId, accountId],
        ),
        <int>{0},
      );
    });
  });

  group('загруженная раньше строка своего счёта закрывает строку', () {
    // Банк в новой выписке за тот же период пишет описание иначе: перенос
    // строки через страницу, другой текст зачисления. Хэш другой — строка
    // та же.
    late int other;

    setUp(() async {
      other = await db
          .into(db.accounts)
          .insert(
            AccountsCompanion.insert(name: 'Freedom', type: AccountType.card),
          );
    });

    ParsedEntry described(String description, {int amount = 1500000}) =>
        ParsedEntry(
          date: DateTime(2026, 11, 30),
          amountMinor: amount,
          type: EntryType.expense,
          description: description,
        );

    Future<void> imported(ParsedEntry e, {required int account}) =>
        repo.createTransaction(
          accountId: account,
          amountMinor: e.amountMinor,
          type: e.type,
          date: e.date,
          importHash: e.importHash,
          source: TransactionSource.import,
        );

    test('та же сумма, тип и день, описание другое → дубль', () async {
      await imported(described('Перевод с карты на карту'), account: accountId);
      expect(
        await find(
          <ParsedEntry>[described('Перевод')],
          accounts: <int?>[accountId],
        ),
        <int>{0},
      );
    });

    test('чужой счёт или другая сумма → не дубль', () async {
      await imported(described('Айгүл Б.'), account: other);
      await imported(described('Айгүл Б.', amount: 1000), account: accountId);
      expect(
        await find(
          <ParsedEntry>[described('Перевод')],
          accounts: <int?>[accountId],
        ),
        isEmpty,
      );
    });

    test('запись, найденная по хэшу, другую строку не закрывает', () async {
      // В базе — только «Айгүл Б.»; новый «Перевод» на ту же сумму идёт в
      // выписке раньше и не должен занять её запись.
      await imported(described('Айгүл Б.'), account: accountId);
      expect(
        await find(
          <ParsedEntry>[described('Перевод'), described('Айгүл Б.')],
          accounts: <int?>[accountId, accountId],
        ),
        <int>{1},
      );
    });
  });
}
