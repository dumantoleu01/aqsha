import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/capture/presentation/cubit/new_payments_cubit.dart';
import 'package:aqsha/features/capture/presentation/cubit/new_payments_state.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/merchant_rules/data/merchant_rules_repository_impl.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/transaction.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late TransactionsRepositoryImpl transactions;
  late MerchantRulesRepositoryImpl rules;
  late int accountId;
  late int food;
  late int cafe;
  final DateTime paidAt = DateTime(2026, 12, 3, 9, 12);

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    transactions = TransactionsRepositoryImpl(db);
    rules = MerchantRulesRepositoryImpl(db);
    accountId = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi Gold', type: AccountType.card),
        );
    final List<CategoryRow> cats = await db.select(db.categories).get();
    food = cats.firstWhere((CategoryRow c) => c.nameRu == 'Продукты').id;
    cafe = cats
        .firstWhere((CategoryRow c) => c.nameRu == 'Кафе и рестораны')
        .id;
  });
  tearDown(() => db.close());

  Future<int> draft({
    String? merchant = 'MAGNUM Cash&Carry',
    int? categoryId,
  }) => transactions.createTransaction(
    accountId: accountId,
    categoryId: categoryId,
    amountMinor: 125000,
    type: EntryType.expense,
    date: paidAt,
    merchant: merchant,
    status: TransactionStatus.draft,
    source: TransactionSource.walletPay,
  );

  NewPaymentsCubit cubit() =>
      NewPaymentsCubit(transactions, CategoriesRepositoryImpl(db), rules);

  Matcher loaded({
    required List<int> draftIds,
    Map<int, int> selected = const <int, int>{},
  }) => isA<NewPaymentsLoaded>()
      .having(
        (NewPaymentsLoaded s) =>
            s.drafts.map((TransactionListItem d) => d.id).toList(),
        'draft ids',
        draftIds,
      )
      .having((NewPaymentsLoaded s) => s.selected, 'selected', selected)
      .having((NewPaymentsLoaded s) => s.lastCapturedAt, 'last', paidAt)
      .having((NewPaymentsLoaded s) => s.categories, 'categories', isNotEmpty);

  test('загрузка: черновики, категории и время последней автозаписи', () async {
    final int id = await draft(categoryId: food);
    final NewPaymentsCubit c = cubit();
    await expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        loaded(draftIds: <int>[id]),
      ]),
    );
    await c.close();
  });

  test(
    'выбор чипа → подтверждение: черновик уходит, правило запомнено',
    () async {
      final int id = await draft(categoryId: food);
      final NewPaymentsCubit c = cubit();
      await c.stream.firstWhere((NewPaymentsState s) => s is NewPaymentsLoaded);

      final Future<void> states = expectLater(
        c.stream,
        emitsInOrder(<Matcher>[
          loaded(draftIds: <int>[id], selected: <int, int>{id: cafe}),
          loaded(draftIds: <int>[]),
        ]),
      );
      c.select(id, cafe);
      final ConfirmedPayment? done = await c.confirm(id);
      await states;

      expect(
        done,
        ConfirmedPayment(
          draftId: id,
          categoryId: cafe,
          previousCategoryId: food,
        ),
      );
      expect(await rules.findCategoryId('magnum cash carry'), cafe);
      final Transaction t = (await transactions.findInRange(
        from: paidAt,
        to: paidAt,
      )).single;
      expect(t.status, TransactionStatus.confirmed);
      expect(t.categoryId, cafe);
      await c.close();
    },
  );

  test('без выбора подтверждается подсказанная категория', () async {
    final int id = await draft(categoryId: food);
    final NewPaymentsCubit c = cubit();
    await c.stream.firstWhere((NewPaymentsState s) => s is NewPaymentsLoaded);

    final ConfirmedPayment? done = await c.confirm(id);

    expect(done?.categoryId, food);
    expect(await rules.findCategoryId('magnum cash carry'), food);
    await c.close();
  });

  test('нет ни подсказки, ни выбора → не подтверждается', () async {
    final int id = await draft();
    final NewPaymentsCubit c = cubit();
    await c.stream.firstWhere((NewPaymentsState s) => s is NewPaymentsLoaded);

    expect(await c.confirm(id), isNull);
    final Transaction t = (await transactions.findInRange(
      from: paidAt,
      to: paidAt,
    )).single;
    expect(t.status, TransactionStatus.draft);
    await c.close();
  });

  test('без продавца правило не создаётся', () async {
    final int id = await draft(merchant: null, categoryId: food);
    final NewPaymentsCubit c = cubit();
    await c.stream.firstWhere((NewPaymentsState s) => s is NewPaymentsLoaded);

    await c.confirm(id);

    expect(await rules.watchRules().first, isEmpty);
    await c.close();
  });

  test(
    '«Отменить» возвращает оплату в черновики с прежней подсказкой',
    () async {
      final int id = await draft(categoryId: food);
      final NewPaymentsCubit c = cubit();
      await c.stream.firstWhere((NewPaymentsState s) => s is NewPaymentsLoaded);
      final Future<NewPaymentsState> emptied = c.stream.firstWhere(
        (NewPaymentsState s) => s is NewPaymentsLoaded && s.drafts.isEmpty,
      );
      c.select(id, cafe);
      final ConfirmedPayment done = (await c.confirm(id))!;
      await emptied;

      final Future<void> states = expectLater(
        c.stream,
        emitsInOrder(<Matcher>[
          loaded(draftIds: <int>[id]),
        ]),
      );
      await c.undo(done);
      await states;

      final Transaction t = (await transactions.findInRange(
        from: paidAt,
        to: paidAt,
      )).single;
      expect(t.status, TransactionStatus.draft);
      expect(t.categoryId, food);
      await c.close();
    },
  );

  test('discard удаляет черновик', () async {
    final int id = await draft(categoryId: food);
    final NewPaymentsCubit c = cubit();
    await c.stream.firstWhere((NewPaymentsState s) => s is NewPaymentsLoaded);

    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[loaded(draftIds: <int>[])]),
    );
    await c.discard(id);
    await states;
    await c.close();
  });
}
