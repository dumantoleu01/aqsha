import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/capture/data/source_accounts_repository_impl.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late SourceAccountsRepositoryImpl repo;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = SourceAccountsRepositoryImpl(db);
  });
  tearDown(() => db.close());

  Future<int> account(String name) => db
      .into(db.accounts)
      .insert(AccountsCompanion.insert(name: name, type: AccountType.card));

  test('нет привязки → null', () async {
    expect(await repo.findAccountId('kaspi gold'), isNull);
  });

  test('save + find; повторный save перепривязывает ключ', () async {
    final int a = await account('Kaspi');
    final int b = await account('Freedom');
    await repo.save(sourceKey: 'kaspi gold', accountId: a);
    expect(await repo.findAccountId('kaspi gold'), a);
    await repo.save(sourceKey: 'kaspi gold', accountId: b);
    expect(await repo.findAccountId('kaspi gold'), b);
    expect(await db.select(db.sourceAccounts).get(), hasLength(1));
  });

  test('удаление счёта удаляет привязку (cascade)', () async {
    final int a = await account('Kaspi');
    await repo.save(sourceKey: 'kaspi gold', accountId: a);
    await (db.delete(
      db.accounts,
    )..where(($AccountsTable t) => t.id.equals(a))).go();
    expect(await repo.findAccountId('kaspi gold'), isNull);
  });
}
