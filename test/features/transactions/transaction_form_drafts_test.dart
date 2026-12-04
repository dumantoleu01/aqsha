import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/categories/domain/category.dart';
import 'package:aqsha/features/merchant_rules/data/merchant_rules_repository_impl.dart';
import 'package:aqsha/features/merchant_rules/domain/merchant_key.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/transaction.dart';
import 'package:aqsha/features/transactions/presentation/cubit/transaction_form_cubit.dart';
import 'package:aqsha/features/transactions/presentation/cubit/transaction_form_state.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// Форма операции: частые категории первыми и «Сохранить» у черновика
/// автозаписи.
void main() {
  late AppDatabase db;
  late TransactionsRepositoryImpl tx;
  late CategoriesRepositoryImpl categories;
  late MerchantRulesRepositoryImpl rules;
  late int gold;
  late int food;
  final DateTime now = DateTime(2026, 12, 4, 14, 30);

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    tx = TransactionsRepositoryImpl(db);
    categories = CategoriesRepositoryImpl(db);
    rules = MerchantRulesRepositoryImpl(db);
    gold = await AccountsRepositoryImpl(db).createAccount(
      name: 'Kaspi Gold',
      type: AccountType.card,
      currency: 'KZT',
      initialBalanceMinor: 0,
    );
    food = (await categories.watchCategories(type: EntryType.expense).first)
        .firstWhere((Category c) => c.nameRu == 'Продукты')
        .id;
  });
  tearDown(() => db.close());

  TransactionFormCubit cubit() => TransactionFormCubit(
    tx,
    AccountsRepositoryImpl(db),
    categories,
    rules,
    clock: () => now,
  );

  test('плитки категорий: самые частые за 90 дней — первыми', () async {
    final List<Category> expense = await categories
        .watchCategories(type: EntryType.expense)
        .first;
    int id(String ru) => expense.firstWhere((Category c) => c.nameRu == ru).id;
    Future<void> spend(String ru, DateTime date) => tx.createTransaction(
      accountId: gold,
      categoryId: id(ru),
      amountMinor: 100,
      type: EntryType.expense,
      date: date,
    );
    await spend('Кафе и рестораны', DateTime(2026, 12, 1));
    await spend('Кафе и рестораны', DateTime(2026, 11, 20));
    await spend('Транспорт', DateTime(2026, 10, 1));
    for (int i = 0; i < 3; i++) {
      await spend('Здоровье', DateTime(2026, 8, 1)); // старше 90 дней
    }

    final TransactionFormCubit c = cubit();
    await c.load();
    final TransactionFormReady s = c.state as TransactionFormReady;
    expect(s.categoriesOfType.take(4).map((Category c) => c.nameRu), <String>[
      'Кафе и рестораны',
      'Транспорт',
      'Продукты',
      'Жильё',
    ]);
    await c.close();
  });

  group('правка черновика из «Новых оплат»', () {
    Future<int> draft({int? categoryId}) => tx.createTransaction(
      accountId: gold,
      categoryId: categoryId,
      amountMinor: 350000,
      type: EntryType.expense,
      date: DateTime(2026, 12, 3),
      merchant: 'MAGNUM',
      importHash: 'cap:A',
      source: TransactionSource.walletPay,
      status: TransactionStatus.draft,
    );

    test('«Сохранить» с категорией подтверждает и запоминает место', () async {
      final int id = await draft();
      final TransactionFormCubit c = cubit();
      await c.load(transactionId: id);
      c.setCategory(food);
      await c.save(amountText: '3500', note: '');

      final Transaction t = (await tx.findById(id))!;
      expect((t.status, t.categoryId), (TransactionStatus.confirmed, food));
      expect(await rules.findCategoryId(MerchantKey.normalize('MAGNUM')), food);
      await c.close();
    });

    test('без категории остаётся черновиком', () async {
      final int id = await draft();
      final TransactionFormCubit c = cubit();
      await c.load(transactionId: id);
      await c.save(amountText: '3000', note: '');

      final Transaction t = (await tx.findById(id))!;
      expect((t.status, t.amountMinor), (TransactionStatus.draft, 300000));
      await c.close();
    });
  });
}
