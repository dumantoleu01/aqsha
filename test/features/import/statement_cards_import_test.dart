import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/domain/account.dart';
import 'package:aqsha/features/import/domain/card_target.dart';
import 'package:aqsha/features/import/domain/match_statement_cards.dart';
import 'package:aqsha/features/import/domain/parsed_statement.dart';
import 'package:aqsha/features/import/domain/statement_group.dart';
import 'package:aqsha/features/import/domain/statement_import_store.dart';
import 'package:aqsha/features/import/domain/statement_row.dart';
import 'package:aqsha/features/import/presentation/cubit/statement_import_cubit.dart';
import 'package:aqsha/features/import/presentation/cubit/statement_import_state.dart';
import 'package:flutter_test/flutter_test.dart';

import 'freedom_cards_test.dart' show threeCards;
import 'statement_test_env.dart';

/// Остатки трёх карт фикстуры в банке на 08.12.2026.
const Map<String, int> bankBalances = <String, int>{
  '1111': 92946,
  '2222': 53453462,
  '3333': 1191406,
};

void main() {
  late StatementTestEnv env;

  setUp(() async {
    env = await StatementTestEnv.create();
    env.reader.text = threeCards;
  });
  tearDown(() => env.db.close());

  Future<StatementImportPreview> preview(StatementImportCubit c) async {
    await c.pick();
    return c.state as StatementImportPreview;
  }

  Future<Account> accountWith(String digits) async =>
      (await env.accounts.watchAccounts().first).firstWhere(
        (Account a) => a.lastDigits == digits,
      );

  group('сопоставление карт со счетами', () {
    test(
      'цифры совпали — этот счёт, нет — «Создать «Freedom ••1111»»',
      () async {
        final int second = await env.account('Freedom 2', lastDigits: '2222');
        final StatementImportCubit c = env.cubit();
        final StatementImportPreview s = await preview(c);
        expect(s.groups.map((StatementGroup g) => g.target), <CardTarget>[
          const CardTarget.create(
            PlannedStatementAccount(
              name: 'Freedom ••1111',
              lastDigits: '1111',
              balanceMinor: 92946,
            ),
          ),
          CardTarget.existing(second),
          const CardTarget.create(
            PlannedStatementAccount(
              name: 'Freedom ••3333',
              lastDigits: '3333',
              balanceMinor: 1191406,
            ),
          ),
        ]);
        await c.close();
      },
    );

    test('архивный счёт с теми же цифрами не подбирается', () async {
      await env.account('Старая карта', lastDigits: '1111', archived: true);
      final StatementImportCubit c = env.cubit();
      final StatementImportPreview s = await preview(c);
      expect(s.groups.first.target, isA<CreateCardAccount>());
      await c.close();
    });

    test('карта без цифр — счёт по умолчанию, как раньше', () {
      const StatementCard card = StatementCard(entries: []);
      final List<CardTarget> targets = matchStatementCards(
        const ParsedStatement(
          bank: StatementBank.kaspi,
          cards: <StatementCard>[card],
        ),
        const <Account>[],
        7,
      );
      expect(targets, <CardTarget>[const CardTarget.existing(7)]);
    });

    Account named(int id, String name, {String? digits}) =>
        Account(id: id, name: name, type: AccountType.card, lastDigits: digits);

    List<CardTarget> single(
      StatementBank bank,
      StatementCard card,
      List<Account> active,
    ) => matchStatementCards(
      ParsedStatement(bank: bank, cards: <StatementCard>[card]),
      active,
      active.first.id,
    );

    test('одна карта: цифр ни у кого нет — свой счёт с именем банка', () {
      expect(
        single(
          StatementBank.kaspi,
          const StatementCard(lastDigits: '3228', entries: []),
          <Account>[named(1, 'Наличные'), named(2, 'Мой kaspi gold')],
        ),
        <CardTarget>[const CardTarget.existing(2)],
      );
      expect(
        single(StatementBank.halyk, const StatementCard(entries: []), <Account>[
          named(1, 'Kaspi'),
          named(2, 'Halyk'),
        ]),
        <CardTarget>[const CardTarget.existing(2)],
      );
    });

    test('счёт банка с другими цифрами или два таких — не угадываем', () {
      expect(
        single(
          StatementBank.kaspi,
          const StatementCard(lastDigits: '3228', entries: []),
          <Account>[named(1, 'Наличные'), named(2, 'Kaspi', digits: '1111')],
        ).single,
        isA<CreateCardAccount>(),
      );
      expect(
        single(StatementBank.kaspi, const StatementCard(entries: []), <Account>[
          named(1, 'Наличные'),
          named(2, 'Kaspi'),
          named(3, 'Kaspi Red'),
        ]),
        <CardTarget>[const CardTarget.existing(1)],
      );
    });

    test(
      'у выписки Freedom из трёх карт по имени счёт не подбирается',
      () async {
        await env.account('Freedom');
        final StatementImportCubit c = env.cubit();
        final StatementImportPreview s = await preview(c);
        expect(
          s.groups.map((StatementGroup g) => g.target),
          everyElement(isA<CreateCardAccount>()),
        );
        await c.close();
      },
    );
  });

  group('выбор счёта у карты', () {
    Account account(int id, {String? digits}) => Account(
      id: id,
      name: 'Счёт $id',
      type: AccountType.card,
      lastDigits: digits,
    );

    test('свои счета, «Создать», «Не импортировать»', () {
      const StatementCard card = StatementCard(
        lastDigits: '1111',
        balanceMinor: 100,
        entries: [],
      );
      expect(
        cardTargetOptions(card, StatementBank.freedom, <Account>[
          account(1),
          account(2),
        ]),
        <CardTarget>[
          const CardTarget.existing(1),
          const CardTarget.existing(2),
          const CardTarget.create(
            PlannedStatementAccount(
              name: 'Freedom ••1111',
              lastDigits: '1111',
              balanceMinor: 100,
            ),
          ),
          const CardTarget.skip(),
        ],
      );
    });

    test('счёт с цифрами карты уже есть — «Создать» не предлагаем', () {
      const StatementCard card = StatementCard(lastDigits: '1111', entries: []);
      expect(
        cardTargetOptions(card, StatementBank.freedom, <Account>[
          account(1, digits: '1111'),
        ]),
        <CardTarget>[const CardTarget.existing(1), const CardTarget.skip()],
      );
    });

    test('карта без цифр — свои счета и «Создать «Kaspi»»', () {
      const StatementCard card = StatementCard(entries: []);
      expect(
        cardTargetOptions(card, StatementBank.kaspi, <Account>[account(1)]),
        <CardTarget>[
          const CardTarget.existing(1),
          const CardTarget.create(PlannedStatementAccount(name: 'Kaspi')),
        ],
      );
    });
  });

  group('запись трёх карт', () {
    test('три новых счёта с цифрами, остатки как у банка', () async {
      final StatementImportCubit c = env.cubit();
      final StatementImportPreview s = await preview(c);
      final StatementImportBatch batch = s.batch;
      expect(batch.transferCount, 12);
      final Future<void> states = expectLater(
        c.stream,
        emitsInOrder(<Object>[
          isA<StatementImportPreview>(),
          StatementImportState.done(
            batch.operationCount,
            transfers: 12,
            accounts: 3,
          ),
        ]),
      );
      await c.importAll();
      await states;
      await c.close();

      for (final MapEntry<String, int> b in bankBalances.entries) {
        final Account a = await accountWith(b.key);
        expect(a.name, 'Freedom ••${b.key}');
        expect(a.type, AccountType.card);
        expect(a.balanceMinor, b.value, reason: a.name);
      }
    });

    test('остаток как у банка при любых снятых галочках', () async {
      final StatementImportCubit c = env.cubit();
      final StatementImportPreview s = await preview(c);
      for (int card = 0; card < s.groups.length; card++) {
        for (int row = 0; row < s.groups[card].rows.length; row += 2) {
          c.setIncluded(card, row, false);
        }
        c.setIncluded(card, 1, true);
      }
      await c.importAll();
      await c.close();

      for (final MapEntry<String, int> b in bankBalances.entries) {
        expect((await accountWith(b.key)).balanceMinor, b.value);
      }
    });

    test('свой счёт без цифр получает цифры карты', () async {
      final int gold = await env.account('Freedom Gold');
      final StatementImportCubit c = env.cubit();
      await preview(c);
      await c.setCardTarget(0, CardTarget.existing(gold));
      await c.importAll();
      await c.close();

      final Account a = await accountWith('1111');
      expect(a.id, gold);
      expect(a.name, 'Freedom Gold');
    });

    test('«Не импортировать» — ни счёта, ни строк этой карты', () async {
      final StatementImportCubit c = env.cubit();
      await preview(c);
      await c.setCardTarget(0, const CardTarget.skip());
      await c.setCardTarget(2, const CardTarget.skip());
      final StatementImportPreview skipped = c.state as StatementImportPreview;
      // Пары с ••1111 и ••3333 распались: «между своими» на ••2222 — без
      // галочки, остались два «с карты на карту» и пополнение.
      const int second = 3;
      expect(skipped.includedCount, second);
      await c.importAll();
      await c.close();

      final List<Account> all = await env.accounts.watchAccounts().first;
      expect(
        all.map((Account a) => a.lastDigits).whereType<String>().toSet(),
        <String>{'0000', '2222'},
      );
      final List<TransactionRow> saved = await env.rows();
      expect(saved, hasLength(second));
      final int created = (await accountWith('2222')).id;
      expect(saved.every((TransactionRow t) => t.accountId == created), isTrue);
    });
  });

  group('переводы между картами', () {
    test(
      '12 переводов на 739 000 ₸: без категории, не доход и не расход',
      () async {
        final StatementImportCubit c = env.cubit();
        await preview(c);
        await c.importAll();
        await c.close();

        final List<TransactionRow> saved = await env.rows();
        final List<TransactionRow> transfers = saved
            .where((TransactionRow t) => t.type == EntryType.transfer)
            .toList();
        expect(transfers, hasLength(12));
        expect(
          transfers.fold(0, (int sum, TransactionRow t) => sum + t.amountMinor),
          73900000,
        );
        expect(
          transfers.every((TransactionRow t) => t.categoryId == null),
          isTrue,
        );
        expect(
          transfers.every((TransactionRow t) => t.transferAccountId != null),
          isTrue,
        );
        expect(
          saved.where(
            (TransactionRow t) =>
                t.type != EntryType.transfer &&
                t.note == 'Между своими счетами',
          ),
          isEmpty,
        );
        expect((await accountWith('2222')).initialBalanceMinor, 452512);
        for (final MapEntry<String, int> b in bankBalances.entries) {
          expect((await accountWith(b.key)).balanceMinor, b.value);
        }
      },
    );

    test('галочка общая у обеих строк перевода', () async {
      final StatementImportCubit c = env.cubit();
      final StatementImportPreview s = await preview(c);
      final StatementRow own = s.groups[0].rows[1];
      expect(own.pair, (card: 1, row: 0));
      expect(own.include, isTrue);
      c.setIncluded(0, 1, false);
      final StatementImportPreview after = c.state as StatementImportPreview;
      expect(after.groups[0].rows[1].include, isFalse);
      expect(after.groups[1].rows[0].include, isFalse);
      expect(after.batch.transferCount, 11);
      await c.close();
    });

    test('повторный импорт: списание — дубль по хэшу, пополнение — '
        '«уже записан переводом»', () async {
      final StatementImportCubit c = env.cubit();
      await preview(c);
      await c.importAll();
      await c.close();

      final StatementImportCubit again = env.cubit();
      final StatementImportPreview s = await preview(again);
      expect(
        s.groups.every((StatementGroup g) => g.target is ExistingCardAccount),
        isTrue,
      );
      expect(
        s.groups
            .expand((StatementGroup g) => g.rows)
            .every((StatementRow r) => r.isDuplicate),
        isTrue,
      );
      expect(s.includedCount, 0);
      await again.close();
    });
  });
}
