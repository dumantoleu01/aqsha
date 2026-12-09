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
  late FindImportDuplicates find;
  late int accountId;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = TransactionsRepositoryImpl(db);
    find = FindImportDuplicates(repo);
    accountId = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card),
        );
  });
  tearDown(() => db.close());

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
    'сверяются только автозаписи (autoPush, walletPay), не ручные',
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
}
