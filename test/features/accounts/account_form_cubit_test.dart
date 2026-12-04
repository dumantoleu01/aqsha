import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/accounts/domain/account.dart';
import 'package:aqsha/features/accounts/presentation/cubit/account_form_cubit.dart';
import 'package:aqsha/features/accounts/presentation/cubit/account_form_state.dart';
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

  Future<int> kaspi() => repo.createAccount(
    name: 'Kaspi',
    type: AccountType.card,
    currency: 'KZT',
    initialBalanceMinor: 1000,
  );

  test('новый: без имени — ошибка; с именем — создан', () async {
    final AccountFormCubit c = AccountFormCubit(repo);
    await c.load();
    c.setType(AccountType.savings);
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        isA<AccountFormReady>().having(
          (AccountFormReady s) => s.nameMissing,
          'нет имени',
          isTrue,
        ),
        isA<AccountFormReady>().having(
          (AccountFormReady s) => s.saving,
          'сохраняется',
          isTrue,
        ),
        isA<AccountFormDone>(),
      ]),
    );
    await c.save(name: '  ', balanceText: '');
    await c.save(name: ' Депозит ', balanceText: '1 000,5');
    await states;

    final Account a = (await repo.watchAccounts().first).single;
    expect(
      (a.name, a.type, a.initialBalanceMinor),
      ('Депозит', AccountType.savings, 100050),
    );
    await c.close();
  });

  test('правка: поля предзаполнены, изменения сохраняются', () async {
    final int id = await kaspi();
    final AccountFormCubit c = AccountFormCubit(repo);
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        isA<AccountFormReady>()
            .having((AccountFormReady s) => s.original?.name, 'имя', 'Kaspi')
            .having((AccountFormReady s) => s.type, 'тип', AccountType.card),
      ]),
    );
    await c.load(accountId: id);
    await states;

    await c.save(name: 'Kaspi Gold', balanceText: '25');
    final Account a = (await repo.findAccount(id))!;
    expect((a.name, a.initialBalanceMinor), ('Kaspi Gold', 2500));
    expect(c.state, isA<AccountFormDone>());
    await c.close();
  });

  test('в архив и восстановить', () async {
    final int id = await kaspi();
    final AccountFormCubit c = AccountFormCubit(repo);
    await c.load(accountId: id);
    await c.archive();
    expect(c.state, isA<AccountFormDone>());
    expect((await repo.findAccount(id))!.isArchived, isTrue);

    final AccountFormCubit again = AccountFormCubit(repo);
    await again.load(accountId: id);
    expect((again.state as AccountFormReady).original!.isArchived, isTrue);
    await again.restore();
    expect((await repo.findAccount(id))!.isArchived, isFalse);
    await c.close();
    await again.close();
  });
}
