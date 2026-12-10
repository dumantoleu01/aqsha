import 'dart:io';

import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/domain/account.dart';
import 'package:aqsha/features/import/domain/card_target.dart';
import 'package:aqsha/features/import/domain/match_statement_cards.dart';
import 'package:aqsha/features/import/domain/new_account_check.dart';
import 'package:aqsha/features/import/domain/parsed_statement.dart';
import 'package:aqsha/features/import/domain/statement_group.dart';
import 'package:aqsha/features/import/presentation/cubit/statement_import_cubit.dart';
import 'package:aqsha/features/import/presentation/cubit/statement_import_state.dart';
import 'package:flutter_test/flutter_test.dart';

import 'freedom_cards_test.dart' show threeCards;
import 'statement_cards_import_test.dart' show bankBalances;
import 'statement_test_env.dart';

const PlannedStatementAccount _gold = PlannedStatementAccount(
  name: 'Freedom ••1111',
  lastDigits: '1111',
);

StatementGroup _group(String? digits, CardTarget target) => StatementGroup(
  card: StatementCard(lastDigits: digits, entries: const []),
  target: target,
  rows: const [],
);

void main() {
  group('выбор счёта у карты: правленый новый счёт', () {
    const StatementCard card = StatementCard(lastDigits: '1111', entries: []);

    test('«Создать» — с правленым именем и цифрами', () {
      const CardTarget edited = CardTarget.create(
        PlannedStatementAccount(name: 'Super Card', lastDigits: '9999'),
      );
      expect(
        cardTargetOptions(
          card,
          StatementBank.freedom,
          const <Account>[],
          current: edited,
        ),
        <CardTarget>[edited, const CardTarget.skip()],
      );
    });

    test('карта без цифр — свои счета и «Создать «Halyk»» без цифр', () {
      expect(
        cardTargetOptions(
          const StatementCard(entries: []),
          StatementBank.halyk,
          const <Account>[
            Account(
              id: 1,
              name: 'Наличные',
              type: AccountType.cash,
              lastDigits: '5555',
            ),
          ],
        ),
        <CardTarget>[
          const CardTarget.existing(1),
          const CardTarget.create(PlannedStatementAccount(name: 'Halyk')),
        ],
      );
    });
  });

  group('проверка нового счёта', () {
    final Map<String, String> taken = takenDigits(
      <StatementGroup>[
        _group('1111', const CardTarget.create(_gold)),
        _group(
          '2222',
          const CardTarget.create(
            PlannedStatementAccount(name: 'Freedom ••2222', lastDigits: '2222'),
          ),
        ),
        _group('3333', const CardTarget.skip()),
      ],
      0,
      const <Account>[
        Account(
          id: 1,
          name: 'Kaspi',
          type: AccountType.card,
          lastDigits: '3228',
        ),
      ],
    );

    test('заняты: цифры активных счетов и других новых карт выписки', () {
      expect(taken, <String, String>{
        '3228': 'Kaspi',
        '2222': 'Freedom ••2222',
      });
    });

    test('имя и 4 свободные цифры — можно; цифры можно убрать', () {
      expect(checkNewAccount('Super Card', '1111', taken), isNull);
      expect(checkNewAccount('Super Card', '9999', taken), isNull);
      expect(checkNewAccount('Super Card', ' ', taken), isNull);
    });

    test('без имени, не 4 цифры, занятые цифры — ошибка', () {
      expect(checkNewAccount('  ', '1111', taken), (
        problem: NewAccountProblem.nameMissing,
        owner: null,
      ));
      expect(checkNewAccount('Super', '12', taken), (
        problem: NewAccountProblem.digitsShort,
        owner: null,
      ));
      expect(checkNewAccount('Super', '3228', taken), (
        problem: NewAccountProblem.digitsTaken,
        owner: 'Kaspi',
      ));
      expect(checkNewAccount('Super', '2222', taken), (
        problem: NewAccountProblem.digitsTaken,
        owner: 'Freedom ••2222',
      ));
    });

    test('правка: имя обрезано, пустые цифры — счёт без цифр', () {
      expect(
        editNewAccount(_gold, name: ' Super Card ', digits: ''),
        const PlannedStatementAccount(name: 'Super Card'),
      );
      expect(
        editNewAccount(_gold, name: 'Super Card', digits: ' 9999 '),
        const PlannedStatementAccount(name: 'Super Card', lastDigits: '9999'),
      );
    });
  });

  group('запись правленого нового счёта', () {
    late StatementTestEnv env;

    setUp(() async => env = await StatementTestEnv.create());
    tearDown(() => env.db.close());

    test('имя и цифры из «Изменить», остаток как у банка', () async {
      env.reader.text = threeCards;
      final StatementImportCubit c = env.cubit();
      await c.pick();
      final StatementImportPreview s = c.state as StatementImportPreview;
      final CreateCardAccount first = s.groups[0].target as CreateCardAccount;
      await c.setCardTarget(
        0,
        CardTarget.create(
          editNewAccount(first.account, name: 'Super Card', digits: '9999'),
        ),
      );
      await c.importAll();
      await c.close();

      final Account a = (await env.accounts.watchAccounts().first).firstWhere(
        (Account a) => a.name == 'Super Card',
      );
      expect(a.lastDigits, '9999');
      expect(a.balanceMinor, bankBalances['1111']);
    });

    test('цифры карты отданы новому счёту — свой счёт без цифр их не '
        'получает', () async {
      env.reader.text = threeCards;
      final int gold = await env.account('Freedom Gold');
      final StatementImportCubit c = env.cubit();
      await c.pick();
      final StatementImportPreview s = c.state as StatementImportPreview;
      final CreateCardAccount first = s.groups[0].target as CreateCardAccount;
      await c.setCardTarget(
        0,
        CardTarget.create(
          editNewAccount(first.account, name: 'Super Card', digits: '2222'),
        ),
      );
      await c.setCardTarget(1, CardTarget.existing(gold));
      await c.importAll();
      await c.close();

      final Account g = (await env.accounts.findAccount(gold))!;
      expect(g.lastDigits, isNull);
    });

    test('выписка без цифр карты — новый счёт «Halyk» без цифр', () async {
      env.reader.text = File(
        'test/fixtures/statements/halyk_zenmoney.txt',
      ).readAsStringSync();
      final StatementImportCubit c = env.cubit();
      await c.pick();
      await c.setCardTarget(
        0,
        const CardTarget.create(PlannedStatementAccount(name: 'Halyk')),
      );
      await c.importAll();
      await c.close();

      final Account h = (await env.accounts.watchAccounts().first).firstWhere(
        (Account a) => a.name == 'Halyk',
      );
      expect(h.lastDigits, isNull);
      expect(await env.rows(), isNotEmpty);
      expect((await env.rows()).every((r) => r.accountId == h.id), isTrue);
    });
  });
}
