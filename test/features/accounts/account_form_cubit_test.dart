import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/accounts/domain/account.dart';
import 'package:aqsha/features/accounts/domain/account_usage.dart';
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

  group('удаление', () {
    test('что удалится и куда уйдут платежи; удалить — счёта нет', () async {
      final int id = await kaspi();
      final int cash = await repo.createAccount(
        name: 'Наличные',
        type: AccountType.cash,
        currency: 'KZT',
        initialBalanceMinor: 0,
      );
      final AccountFormCubit c = AccountFormCubit(repo);
      await c.load(accountId: id);
      final AccountRemoval? r = await c.removal();
      expect(r!.usage, const AccountUsage());
      expect(r.heir!.id, cash);

      await c.delete(heirId: cash);
      expect(c.state, isA<AccountFormDone>());
      expect(await repo.findAccount(id), isNull);
      await c.close();
    });

    test('единственный активный счёт — наследника нет', () async {
      final int id = await kaspi();
      final AccountFormCubit c = AccountFormCubit(repo);
      await c.load(accountId: id);
      expect((await c.removal())!.heir, isNull);
      await c.close();
    });

    test('у нового счёта удалять нечего', () async {
      final AccountFormCubit c = AccountFormCubit(repo);
      await c.load();
      expect(await c.removal(), isNull);
      await c.close();
    });
  });

  group('последние 4 цифры', () {
    test('сохраняются у нового и у правки; пусто — без цифр', () async {
      final AccountFormCubit c = AccountFormCubit(repo);
      await c.load();
      await c.save(name: 'Freedom', balanceText: '', digitsText: '0707');
      final Account a = (await repo.watchAccounts().first).single;
      expect(a.lastDigits, '0707');
      expect(a.digitsLabel, '••0707');

      final AccountFormCubit edit = AccountFormCubit(repo);
      await edit.load(accountId: a.id);
      await edit.save(name: 'Freedom', balanceText: '', digitsText: ' ');
      final Account cleared = (await repo.findAccount(a.id))!;
      expect(cleared.lastDigits, isNull);
      expect(cleared.digitsLabel, isNull);
      await c.close();
      await edit.close();
    });

    test('1–3 цифры — ошибка «нужно 4 цифры», ничего не записано', () async {
      final AccountFormCubit c = AccountFormCubit(repo);
      await c.load();
      await c.save(name: 'Freedom', balanceText: '', digitsText: '170');
      final AccountFormReady s = c.state as AccountFormReady;
      expect(s.digitsProblem, AccountDigitsProblem.short);
      expect(s.saving, isFalse);
      expect(await repo.watchAccounts().first, isEmpty);
      await c.close();
    });

    test('цифры другого активного счёта — ошибка с его именем', () async {
      final int other = await repo.createAccount(
        name: 'Freedom Super Card',
        type: AccountType.card,
        currency: 'KZT',
        initialBalanceMinor: 0,
        lastDigits: '1707',
      );
      final AccountFormCubit c = AccountFormCubit(repo);
      await c.load();
      await c.save(name: 'Ещё карта', balanceText: '', digitsText: '1707');
      final AccountFormReady s = c.state as AccountFormReady;
      expect(s.digitsProblem, AccountDigitsProblem.taken);
      expect(s.digitsOwner, 'Freedom Super Card');
      expect(await repo.watchAccounts().first, hasLength(1));

      // Свой же счёт со своими цифрами сохраняется.
      final AccountFormCubit edit = AccountFormCubit(repo);
      await edit.load(accountId: other);
      await edit.save(name: 'Freedom', balanceText: '', digitsText: '1707');
      expect(edit.state, isA<AccountFormDone>());

      // Цифры архивного счёта свободны.
      await repo.archiveAccount(other);
      await c.save(name: 'Ещё карта', balanceText: '', digitsText: '1707');
      expect(c.state, isA<AccountFormDone>());
      await c.close();
      await edit.close();
    });
  });
}
