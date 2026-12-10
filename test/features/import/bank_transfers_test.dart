import 'dart:io';

import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/domain/account.dart';
import 'package:aqsha/features/import/domain/card_target.dart';
import 'package:aqsha/features/import/domain/find_transfer_counterparts.dart';
import 'package:aqsha/features/import/domain/parsed_entry.dart';
import 'package:aqsha/features/import/domain/parsed_statement.dart';
import 'package:aqsha/features/import/domain/statement_group.dart';
import 'package:aqsha/features/import/domain/statement_row.dart';
import 'package:aqsha/features/import/presentation/cubit/statement_import_cubit.dart';
import 'package:aqsha/features/import/presentation/cubit/statement_import_state.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';

import 'freedom_cards_test.dart' show threeCards;
import 'statement_test_env.dart';

/// Kaspi Gold 30.11–08.12.2026: 5 строк «С карты другого банка» — пары к
/// «Перевод с карты на карту» во Freedom (обезличена).
final String kaspiText = File(
  'test/fixtures/statements/kaspi_gold_transfers.txt',
).readAsStringSync();

/// Остаток Kaspi в фикстуре «Доступно на 30.11.26» — до операций 30.11;
/// импорт ставит его начальным остатком счёта.
const int kaspiOpening = 154799;

/// Приход Kaspi по строкам фикстуры без пяти переводов.
const int kaspiOwnNet =
    300000 - 20000 - 162000 - 2100000 + 1000000 - 245000 - 190000;

void main() {
  late StatementTestEnv env;
  late int kaspi;

  setUp(() async {
    env = await StatementTestEnv.create();
    kaspi = await env.account('Kaspi Gold');
  });
  tearDown(() => env.db.close());

  Future<void> importFreedom() async {
    env.reader.text = threeCards;
    final StatementImportCubit c = env.cubit();
    await c.pick();
    await c.importAll();
    await c.close();
  }

  Future<StatementImportPreview> previewKaspi(StatementImportCubit c) async {
    env.reader.text = kaspiText;
    await c.pick();
    await c.setCardTarget(0, CardTarget.existing(kaspi));
    return c.state as StatementImportPreview;
  }

  Future<void> importKaspi() async {
    final StatementImportCubit c = env.cubit();
    await previewKaspi(c);
    await c.importAll();
    await c.close();
  }

  Future<List<TransactionRow>> transfersTo(int account) async =>
      (await env.rows())
          .where(
            (TransactionRow t) =>
                t.type == EntryType.transfer && t.transferAccountId == account,
          )
          .toList();

  Future<Account> account(int id) async =>
      (await env.accounts.findAccount(id))!;

  Future<Account> withDigits(String digits) async =>
      (await env.accounts.findByLastDigits(digits))!;

  test(
    'сначала Freedom, потом Kaspi: 5 записей Freedom → переводы на Kaspi',
    () async {
      await importFreedom();
      final StatementImportCubit c = env.cubit();
      final StatementImportPreview s = await previewKaspi(c);
      final List<StatementRow> linked = s.groups.single.rows
          .where((StatementRow r) => r.counterpart != null)
          .toList();
      expect(linked, hasLength(5));
      expect(s.batch.transferCount, 5);
      await c.importAll();
      await c.close();

      final List<TransactionRow> incoming = await transfersTo(kaspi);
      expect(incoming, hasLength(5));
      expect(
        incoming.fold(0, (int sum, TransactionRow t) => sum + t.amountMinor),
        12500000,
      );
      expect(
        (await env.rows()).where(
          (TransactionRow t) =>
              t.accountId == kaspi && t.note == 'С карты другого банка',
        ),
        isEmpty,
      );
      expect(
        (await account(kaspi)).balanceMinor,
        kaspiOpening + kaspiOwnNet + 12500000,
      );
      expect((await withDigits('2222')).balanceMinor, 53453462);
      expect((await withDigits('3333')).balanceMinor, 1191406);
    },
  );

  test('сначала Kaspi, потом Freedom — то же самое', () async {
    await importKaspi();
    expect(
      (await env.rows()).where(
        (TransactionRow t) => t.type == EntryType.income,
      ),
      hasLength(7),
    );
    await importFreedom();

    final List<TransactionRow> incoming = await transfersTo(kaspi);
    expect(incoming, hasLength(5));
    expect(incoming.every((TransactionRow t) => t.categoryId == null), isTrue);
    expect(
      (await account(kaspi)).balanceMinor,
      kaspiOpening + kaspiOwnNet + 12500000,
    );
    expect((await withDigits('1111')).balanceMinor, 92946);
    expect((await withDigits('2222')).balanceMinor, 53453462);
    expect((await withDigits('3333')).balanceMinor, 1191406);
  });

  test('повторный импорт обеих выписок — ничего нового', () async {
    await importFreedom();
    await importKaspi();
    final int before = (await env.rows()).length;

    env.reader.text = threeCards;
    final StatementImportCubit f = env.cubit();
    await f.pick();
    expect((f.state as StatementImportPreview).includedCount, 0);
    await f.close();

    final StatementImportCubit k = env.cubit();
    expect((await previewKaspi(k)).includedCount, 0);
    await k.close();
    expect((await env.rows()).length, before);
  });

  test(
    'галочка снята — строка пишется доходом, запись Freedom не меняется',
    () async {
      await importFreedom();
      final StatementImportCubit c = env.cubit();
      final StatementImportPreview s = await previewKaspi(c);
      final int row = s.groups.single.rows.indexWhere(
        (StatementRow r) => r.counterpart != null,
      );
      c.setLinked(0, row, false);
      final StatementImportPreview after = c.state as StatementImportPreview;
      expect(after.batch.transferCount, 4);
      await c.importAll();
      await c.close();

      expect(await transfersTo(kaspi), hasLength(4));
      expect(
        (await env.rows()).where(
          (TransactionRow t) =>
              t.accountId == kaspi &&
              t.type == EntryType.income &&
              t.note == 'С карты другого банка',
        ),
        hasLength(1),
      );
    },
  );

  group('поиск записи на другом счёте', () {
    late FindTransferCounterparts find;

    setUp(() => find = FindTransferCounterparts(env.transactions));

    Future<int> record(
      int accountId, {
      required EntryType type,
      String note = 'С карты другого банка',
      int day = 8,
      int amount = 1500000,
      TransactionStatus status = TransactionStatus.confirmed,
      TransactionSource source = TransactionSource.import,
    }) => env.db
        .into(env.db.transactions)
        .insert(
          TransactionsCompanion.insert(
            accountId: accountId,
            amountMinor: amount,
            type: type,
            date: DateTime(2026, 12, day, 10),
            note: Value<String?>(note),
            status: Value<TransactionStatus>(status),
            source: Value<TransactionSource>(source),
          ),
        );

    StatementGroup group(List<ParsedEntry> rows, {int? accountId}) =>
        StatementGroup(
          card: StatementCard(entries: rows),
          target: CardTarget.existing(accountId ?? env.freedom),
          rows: <StatementRow>[
            for (final ParsedEntry e in rows) StatementRow(entry: e),
          ],
        );

    ParsedEntry out({int day = 8, int amount = 1500000}) => ParsedEntry(
      date: DateTime(2026, 12, day),
      amountMinor: amount,
      type: EntryType.expense,
      description: 'Перевод с карты на карту',
    );

    test('ближайшая по дате запись другого счёта, обратная сторона', () async {
      await record(kaspi, type: EntryType.income, day: 7);
      final int near = await record(kaspi, type: EntryType.income);
      final found = await find(<StatementGroup>[
        group(<ParsedEntry>[out()]),
      ]);
      expect(found.values.single.transactionId, near);
      expect(found.values.single.accountId, kaspi);
    });

    test('не пара: 2 дня, тот же счёт, уже перевод, нет слов', () async {
      await record(kaspi, type: EntryType.income, day: 6);
      await record(env.freedom, type: EntryType.income);
      await record(kaspi, type: EntryType.transfer);
      await record(
        kaspi,
        type: EntryType.income,
        note: 'Әділ Ә.',
        amount: 1000000,
      );
      final found = await find(<StatementGroup>[
        group(<ParsedEntry>[out(), out(amount: 1000000)]),
      ]);
      expect(found, isEmpty);
    });

    test('две строки на одну запись — пара только у одной', () async {
      await record(kaspi, type: EntryType.income);
      final found = await find(<StatementGroup>[
        group(<ParsedEntry>[out(), out()]),
      ]);
      expect(found, hasLength(1));
    });

    test('черновик автозаписи становится подтверждённым переводом', () async {
      final int draft = await record(
        kaspi,
        type: EntryType.income,
        status: TransactionStatus.draft,
        source: TransactionSource.autoPush,
      );
      env.reader.text =
          'АО "Фридом Банк Казахстан"\n'
          '08.12.2026 -15,000.00 ₸ KZT Перевод Перевод с карты на карту\n';
      final StatementImportCubit c = env.cubit();
      await c.pick();
      expect((c.state as StatementImportPreview).batch.transferCount, 1);
      await c.importAll();
      await c.close();
      final TransactionRow t = (await env.rows()).firstWhere(
        (TransactionRow t) => t.id == draft,
      );
      expect(t.type, EntryType.transfer);
      expect(t.status, TransactionStatus.confirmed);
      expect(t.accountId, env.freedom);
      expect(t.transferAccountId, kaspi);
    });
  });
}
