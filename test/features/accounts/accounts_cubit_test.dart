import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/accounts/domain/account.dart';
import 'package:aqsha/features/accounts/presentation/cubit/accounts_cubit.dart';
import 'package:aqsha/features/accounts/presentation/cubit/accounts_state.dart';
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

  Matcher lists(List<String> active, List<String> archived) =>
      isA<AccountsLoaded>().having(
        (AccountsLoaded s) =>
            '${s.accounts.map((Account a) => a.name).join(', ')}'
            ' | ${s.archived.map((Account a) => a.name).join(', ')}',
        'активные | архив',
        '${active.join(', ')} | ${archived.join(', ')}',
      );

  test('архив — отдельным списком; «Восстановить» возвращает счёт', () async {
    final int gold = await repo.createAccount(
      name: 'Kaspi Gold',
      type: AccountType.card,
      currency: 'KZT',
      initialBalanceMinor: 0,
    );
    await repo.createAccount(
      name: 'Наличные',
      type: AccountType.cash,
      currency: 'KZT',
      initialBalanceMinor: 0,
    );

    final AccountsCubit cubit = AccountsCubit(repo);
    final Future<void> states = expectLater(
      cubit.stream,
      emitsInOrder(<Matcher>[
        lists(<String>['Kaspi Gold', 'Наличные'], <String>[]),
        emitsThrough(lists(<String>['Наличные'], <String>['Kaspi Gold'])),
        emitsThrough(lists(<String>['Kaspi Gold', 'Наличные'], <String>[])),
      ]),
    );
    await cubit.stream.first;
    await cubit.archive(gold);
    await cubit.stream.firstWhere(
      (AccountsState s) => s is AccountsLoaded && s.archived.isNotEmpty,
    );
    await cubit.restore(gold);
    await states;
    await cubit.close();
  });
}
