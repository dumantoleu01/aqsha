import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/domain/account.dart';
import 'package:aqsha/features/import/domain/card_target.dart';
import 'package:aqsha/features/import/domain/match_statement_cards.dart';
import 'package:aqsha/features/import/domain/parsed_statement.dart';
import 'package:aqsha/features/import/domain/statement_group.dart';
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

    test('карта без цифр — только свои счета', () {
      const StatementCard card = StatementCard(entries: []);
      expect(
        cardTargetOptions(card, StatementBank.kaspi, <Account>[account(1)]),
        <CardTarget>[const CardTarget.existing(1)],
      );
    });
  });

  group('запись трёх карт', () {
    test('три новых счёта с цифрами, остатки как у банка', () async {
      final StatementImportCubit c = env.cubit();
      final StatementImportPreview s = await preview(c);
      final Future<void> states = expectLater(
        c.stream,
        emitsInOrder(<Object>[
          isA<StatementImportPreview>(),
          StatementImportState.done(s.includedCount, accounts: 3),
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
      c.setCardTarget(0, CardTarget.existing(gold));
      await c.importAll();
      await c.close();

      final Account a = await accountWith('1111');
      expect(a.id, gold);
      expect(a.name, 'Freedom Gold');
    });

    test('«Не импортировать» — ни счёта, ни строк этой карты', () async {
      final StatementImportCubit c = env.cubit();
      final StatementImportPreview s = await preview(c);
      final int second = s.groups[1].included.length;
      c.setCardTarget(0, const CardTarget.skip());
      c.setCardTarget(2, const CardTarget.skip());
      final StatementImportPreview skipped = c.state as StatementImportPreview;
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
}
