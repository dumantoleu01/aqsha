import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/accounts/domain/account.dart';
import 'package:aqsha/features/accounts/domain/account_usage.dart';
import 'package:aqsha/features/import/domain/find_import_duplicates.dart';
import 'package:aqsha/features/import/domain/parsed_entry.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// Kaspi (удаляем) и Freedom: у Kaspi расход, доход и черновик; переводы
/// Freedom → Kaspi и Kaspi → Freedom; платёж Kaspi с отметкой об оплате
/// расходом Kaspi; привязка автозаписи к Kaspi.
class _Ledger {
  _Ledger(this.db) : repo = AccountsRepositoryImpl(db);

  final AppDatabase db;
  final AccountsRepositoryImpl repo;
  late final int kaspi;
  late final int freedom;
  late final int payment;
  late final int paidBy;

  Future<int> _account(String name, int initial) => repo.createAccount(
    name: name,
    type: AccountType.card,
    currency: 'KZT',
    initialBalanceMinor: initial,
  );

  Future<int> _entry(
    int account,
    int amount,
    EntryType type, {
    int? to,
    TransactionStatus status = TransactionStatus.confirmed,
    String? hash,
  }) => db
      .into(db.transactions)
      .insert(
        TransactionsCompanion.insert(
          accountId: account,
          amountMinor: amount,
          type: type,
          date: DateTime(2026, 12, 5),
          transferAccountId: Value<int?>(to),
          status: Value<TransactionStatus>(status),
          note: const Value<String?>('перевод'),
          importHash: Value<String?>(hash),
          source: Value<TransactionSource>(
            hash == null ? TransactionSource.manual : TransactionSource.import,
          ),
        ),
      );

  Future<void> seed() async {
    kaspi = await _account('Kaspi', 100000);
    freedom = await _account('Freedom', 500000);
    paidBy = await _entry(kaspi, 30000, EntryType.expense);
    await _entry(kaspi, 20000, EntryType.income);
    await _entry(
      kaspi,
      1000,
      EntryType.expense,
      status: TransactionStatus.draft,
    );
    await _entry(freedom, 70000, EntryType.transfer, to: kaspi);
    await _entry(kaspi, 40000, EntryType.transfer, to: freedom);
    await _entry(freedom, 5000, EntryType.expense);
    payment = await db
        .into(db.recurringPayments)
        .insert(
          RecurringPaymentsCompanion.insert(
            name: 'Интернет',
            kind: PaymentKind.subscription,
            amountMinor: 30000,
            accountId: kaspi,
            frequency: PaymentFrequency.monthly,
            scheduleDay: 5,
            startDate: DateTime(2026, 11, 1),
          ),
        );
    await db
        .into(db.paymentMarks)
        .insert(
          PaymentMarksCompanion.insert(
            paymentId: payment,
            period: '2026-12',
            transactionId: Value<int?>(paidBy),
          ),
        );
    await db
        .into(db.sourceAccounts)
        .insert(
          SourceAccountsCompanion.insert(sourceKey: 'kaspi', accountId: kaspi),
        );
  }

  Future<int> balance(int id) async =>
      (await repo.findAccount(id))!.balanceMinor;
}

void main() {
  late _Ledger l;

  setUp(() async {
    l = _Ledger(AppDatabase.forTesting(NativeDatabase.memory()));
    await l.seed();
  });
  tearDown(() => l.db.close());

  test('что будет при удалении: операции, переводы, платежи', () async {
    expect(
      await l.repo.accountUsage(l.kaspi),
      const AccountUsage(entries: 3, transfers: 2, payments: 1),
    );
    expect(
      await l.repo.accountUsage(l.freedom),
      const AccountUsage(entries: 1, transfers: 2),
    );
  });

  test('удаление: операций счёта нет, остаток другого счёта прежний', () async {
    final int freedomBefore = await l.balance(l.freedom);
    expect(freedomBefore, 500000 - 70000 + 40000 - 5000);

    await l.repo.deleteAccount(l.kaspi, heirId: l.freedom);

    expect(await l.repo.findAccount(l.kaspi), isNull);
    expect(await l.balance(l.freedom), freedomBefore);
    final List<TransactionRow> left = await l.db
        .select(l.db.transactions)
        .get();
    expect(left.every((TransactionRow t) => t.accountId == l.freedom), isTrue);
    expect(
      left.every((TransactionRow t) => t.transferAccountId == null),
      isTrue,
    );
    expect(
      left.map((TransactionRow t) => (t.type, t.amountMinor, t.note)),
      unorderedEquals(<Object>[
        (EntryType.expense, 70000, 'перевод'),
        (EntryType.income, 40000, 'перевод'),
        (EntryType.expense, 5000, 'перевод'),
      ]),
    );
  });

  test(
    'платёж переходит на другой счёт, отметка «оплачено» остаётся',
    () async {
      await l.repo.deleteAccount(l.kaspi, heirId: l.freedom);

      final RecurringPaymentRow p =
          await (l.db.select(l.db.recurringPayments)
                ..where(($RecurringPaymentsTable t) => t.id.equals(l.payment)))
              .getSingle();
      expect(p.accountId, l.freedom);
      final PaymentMarkRow mark = await l.db
          .select(l.db.paymentMarks)
          .getSingle();
      expect(mark.period, '2026-12');
      expect(mark.transactionId, isNull);
      expect(await l.db.select(l.db.sourceAccounts).get(), isEmpty);
    },
  );

  test('список счетов обновляется сам', () async {
    final Future<void> lists = expectLater(
      l.repo.watchAccounts().map(
        (List<Account> a) => a.map((Account x) => x.name).toList(),
      ),
      emitsThrough(<String>['Freedom']),
    );
    await l.repo.deleteAccount(l.kaspi, heirId: l.freedom);
    await lists;
  });

  test(
    'строку выписки удалённого счёта можно загрузить в новый счёт',
    () async {
      // Пополнение из выписки Kaspi записалось переводом Freedom → Kaspi.
      // После удаления Kaspi это расход Freedom — без отпечатка строки Kaspi,
      // иначе выписка нового счёта Kaspi сочтёт пополнение уже загруженным.
      final ParsedEntry row = ParsedEntry(
        date: DateTime(2026, 12, 5),
        amountMinor: 15000,
        type: EntryType.income,
        description: 'С карты другого банка',
      );
      await l._entry(
        l.freedom,
        15000,
        EntryType.transfer,
        to: l.kaspi,
        hash: row.importHash,
      );

      await l.repo.deleteAccount(l.kaspi, heirId: l.freedom);
      final int kaspi = await l._account('Kaspi', 0);

      final FindImportDuplicates find = FindImportDuplicates(
        TransactionsRepositoryImpl(l.db),
      );
      expect(
        (await find(<ParsedEntry>[row], accounts: <int?>[kaspi])).rows,
        isEmpty,
      );
    },
  );
}
