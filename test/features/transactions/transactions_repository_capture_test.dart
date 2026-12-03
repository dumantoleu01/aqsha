import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/transaction.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// Запросы репозитория, нужные экрану «Новые оплаты».
void main() {
  late AppDatabase db;
  late TransactionsRepositoryImpl repo;
  late int accountId;
  late int food;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = TransactionsRepositoryImpl(db);
    accountId = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card),
        );
    final List<CategoryRow> cats = await db.select(db.categories).get();
    food = cats.firstWhere((CategoryRow c) => c.nameRu == 'Продукты').id;
  });
  tearDown(() => db.close());

  Future<int> add(
    DateTime date, {
    int? categoryId,
    TransactionStatus status = TransactionStatus.draft,
    TransactionSource source = TransactionSource.walletPay,
  }) => repo.createTransaction(
    accountId: accountId,
    categoryId: categoryId,
    amountMinor: 350000,
    type: EntryType.expense,
    date: date,
    merchant: 'MAGNUM',
    status: status,
    source: source,
  );

  test('watchDrafts отдаёт id подсказанной категории и источник', () async {
    await add(DateTime(2026, 12, 3, 9), categoryId: food);
    final TransactionListItem draft = (await repo.watchDrafts().first).single;
    expect(draft.categoryId, food);
    expect(draft.source, TransactionSource.walletPay);
  });

  group('watchLatestAutoCaptureAt', () {
    test('нет автозаписей → null', () async {
      await add(DateTime(2026, 12, 3), source: TransactionSource.manual);
      expect(await repo.watchLatestAutoCaptureAt().first, isNull);
    });

    test(
      'самая свежая дата среди walletPay и autoPush, любой статус',
      () async {
        await add(DateTime(2026, 12, 1), source: TransactionSource.walletPay);
        await add(
          DateTime(2026, 12, 2, 18, 5),
          source: TransactionSource.autoPush,
          status: TransactionStatus.confirmed,
        );
        await add(DateTime(2026, 12, 3), source: TransactionSource.import);
        await add(DateTime(2026, 12, 4), source: TransactionSource.manual);
        expect(
          await repo.watchLatestAutoCaptureAt().first,
          DateTime(2026, 12, 2, 18, 5),
        );
      },
    );
  });

  test('revertToDraft возвращает статус и прежнюю категорию', () async {
    final int id = await add(DateTime(2026, 12, 3));
    await repo.confirmDraft(id, categoryId: food);

    await repo.revertToDraft(id, categoryId: null);

    final Transaction t = (await repo.findInRange(
      from: DateTime(2026, 12, 3),
      to: DateTime(2026, 12, 4),
    )).single;
    expect(t.status, TransactionStatus.draft);
    expect(t.categoryId, isNull);
  });
}
