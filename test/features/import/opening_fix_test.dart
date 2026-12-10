import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/domain/account.dart';
import 'package:aqsha/features/import/domain/card_target.dart';
import 'package:aqsha/features/import/domain/opening_fix.dart';
import 'package:aqsha/features/import/domain/statement_group.dart';
import 'package:aqsha/features/import/presentation/cubit/statement_import_cubit.dart';
import 'package:aqsha/features/import/presentation/cubit/statement_import_state.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';

import 'bank_transfers_test.dart' show kaspiOpening, kaspiOwnNet, kaspiText;
import 'statement_test_env.dart';

/// Импорт в свой счёт поправляет его начальный остаток: остаток на начало
/// выписки — как в банке.
void main() {
  late StatementTestEnv env;
  late int kaspi;

  setUp(() async {
    env = await StatementTestEnv.create();
    kaspi = await env.account('Kaspi Gold');
    env.reader.text = kaspiText;
  });
  tearDown(() => env.db.close());

  Future<StatementImportPreview> preview(StatementImportCubit c) async {
    await c.pick();
    return c.state as StatementImportPreview;
  }

  Future<Account> account(int id) async =>
      (await env.accounts.findAccount(id))!;

  Future<void> spend(int account, int minor, DateTime date) =>
      env.transactions.createTransaction(
        accountId: account,
        amountMinor: minor,
        type: EntryType.expense,
        date: date,
      );

  test('остаток до выписки в Aqsha 0, в банке 1 547,99 — предлагаем', () async {
    final StatementImportCubit c = env.cubit();
    final StatementGroup g = (await preview(c)).groups.single;
    expect(g.target, CardTarget.existing(kaspi));
    expect(
      g.openingFix,
      OpeningFix(
        accountId: kaspi,
        date: DateTime(2026, 11, 30),
        bankMinor: kaspiOpening,
        fromMinor: 0,
        toMinor: kaspiOpening,
      ),
    );
    await c.close();
  });

  test(
    'записи до выписки учитываются: остаток на 30.11 — как в банке',
    () async {
      await spend(kaspi, 100000, DateTime(2026, 11, 29, 18));
      await spend(kaspi, 5000, DateTime(2026, 11, 30, 9)); // день выписки — нет
      final StatementImportCubit c = env.cubit();
      final OpeningFix? fix = (await preview(c)).groups.single.openingFix;
      expect(fix?.toMinor, kaspiOpening + 100000);
      await c.close();
    },
  );

  test('запись: начальный остаток поправлен, текущий — с операциями', () async {
    final StatementImportCubit c = env.cubit();
    await preview(c);
    final Future<void> done = expectLater(
      c.stream,
      emitsThrough(
        isA<StatementImportDone>().having(
          (StatementImportDone d) => d.openings,
          'поправлено',
          1,
        ),
      ),
    );
    await c.importAll();
    await done;
    await c.close();
    final Account a = await account(kaspi);
    expect(a.initialBalanceMinor, kaspiOpening);
    expect(a.balanceMinor, kaspiOpening + kaspiOwnNet + 12500000);
  });

  test('галочку сняли — начальный остаток не трогаем', () async {
    final StatementImportCubit c = env.cubit();
    await preview(c);
    c.setOpeningFix(0, false);
    expect(
      (c.state as StatementImportPreview).groups.single.openingFix?.apply,
      isFalse,
    );
    await c.importAll();
    await c.close();
    expect((await account(kaspi)).initialBalanceMinor, 0);
  });

  test('повторный импорт: строк нет, но остаток можно поправить', () async {
    final StatementImportCubit first = env.cubit();
    await preview(first);
    first.setOpeningFix(0, false);
    await first.importAll();
    await first.close();

    final StatementImportCubit again = env.cubit();
    final StatementImportPreview s = await preview(again);
    expect(s.includedCount, 0);
    expect(s.groups.single.openingFix?.toMinor, kaspiOpening);
    expect(s.batch.isEmpty, isFalse);
    await again.importAll();
    expect(again.state, const StatementImportState.done(0, openings: 1));
    await again.close();
    expect((await account(kaspi)).initialBalanceMinor, kaspiOpening);

    final StatementImportCubit third = env.cubit();
    final StatementImportPreview t = await preview(third);
    expect(t.groups.single.openingFix, isNull);
    expect(t.batch.isEmpty, isTrue);
    await third.close();
  });

  test('новый счёт и «Не импортировать» — без поправки', () async {
    final StatementImportCubit c = env.cubit();
    await preview(c);
    await c.setCardTarget(
      0,
      const CardTarget.create(
        PlannedStatementAccount(
          name: 'Kaspi ••4444',
          lastDigits: '4444',
          balanceMinor: 2080259,
        ),
      ),
    );
    expect(
      (c.state as StatementImportPreview).groups.single.openingFix,
      isNull,
    );
    await c.setCardTarget(0, const CardTarget.skip());
    expect(
      (c.state as StatementImportPreview).groups.single.openingFix,
      isNull,
    );
    await c.close();
  });

  test('другой свой счёт — поправка для него', () async {
    final StatementImportCubit c = env.cubit();
    await preview(c);
    await c.setCardTarget(0, CardTarget.existing(env.cash));
    final OpeningFix? fix =
        (c.state as StatementImportPreview).groups.single.openingFix;
    expect(fix?.accountId, env.cash);
    expect(fix?.toMinor, kaspiOpening);
    await c.close();
  });

  test('остаток счёта на дату: начальный + подтверждённые до неё', () async {
    await env.db
        .update(env.db.accounts)
        .write(const AccountsCompanion(initialBalanceMinor: Value<int>(1000)));
    await spend(kaspi, 300, DateTime(2026, 11, 29));
    await env.transactions.createTransaction(
      accountId: env.cash,
      amountMinor: 50,
      type: EntryType.transfer,
      transferAccountId: kaspi,
      date: DateTime(2026, 11, 28),
    );
    await env.transactions.createTransaction(
      accountId: kaspi,
      amountMinor: 70,
      type: EntryType.expense,
      date: DateTime(2026, 11, 27),
      status: TransactionStatus.draft,
    );
    await spend(kaspi, 9, DateTime(2026, 11, 30));
    expect(
      await env.accounts.balanceBefore(kaspi, DateTime(2026, 11, 30)),
      1000 - 300 + 50,
    );
  });
}
