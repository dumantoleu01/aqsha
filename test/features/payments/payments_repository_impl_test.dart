import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/payments/data/payments_repository_impl.dart';
import 'package:aqsha/features/payments/domain/payment_due.dart';
import 'package:aqsha/features/payments/domain/payment_mark.dart';
import 'package:aqsha/features/payments/domain/payment_schedule.dart';
import 'package:aqsha/features/payments/domain/recurring_payment.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late PaymentsRepositoryImpl repo;
  late int gold;
  late int connection;

  RecurringPayment draft({String name = 'Интернет'}) => RecurringPayment(
    id: 0,
    name: name,
    kind: PaymentKind.utility,
    amountMinor: 799000,
    accountId: gold,
    categoryId: connection,
    schedule: const PaymentSchedule.monthly(9),
    startDate: DateTime(2026, 12, 1),
    reminder: PaymentReminder.dayBefore,
  );

  PaymentDue december(int paymentId) => PaymentDue(
    paymentId: paymentId,
    date: DateTime(2026, 12, 9),
    period: '2026-12',
  );

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = PaymentsRepositoryImpl(db);
    gold = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi Gold', type: AccountType.card),
        );
    connection = (await db.select(db.categories).get())
        .firstWhere((CategoryRow c) => c.nameRu == 'Связь')
        .id;
  });
  tearDown(() => db.close());

  test('создать, найти, поменять — все поля на месте', () async {
    final int id = await repo.createPayment(draft());
    final RecurringPayment saved = (await repo.findPayment(id))!;
    expect(saved, draft().copyWith(id: id));

    await repo.updatePayment(
      saved.copyWith(
        name: 'Kaspi рассрочка',
        schedule: const PaymentSchedule.yearly(month: 3, day: 5),
        totalCount: 12,
        paidBeforeCount: 6,
      ),
    );
    final RecurringPayment updated = (await repo.findPayment(id))!;
    expect(updated.name, 'Kaspi рассрочка');
    expect(updated.schedule, const PaymentSchedule.yearly(month: 3, day: 5));
    expect((updated.totalCount, updated.paidBeforeCount), (12, 6));
  });

  test(
    'архив: пропадает из списка, есть в архиве, восстанавливается',
    () async {
      final int id = await repo.createPayment(draft());
      await repo.createPayment(draft(name: 'Садик'));
      await repo.archivePayment(id);
      expect(
        (await repo.watchPayments().first).map((RecurringPayment p) => p.name),
        <String>['Садик'],
      );
      expect((await repo.watchArchivedPayments().first).single.id, id);
      await repo.restorePayment(id);
      expect(await repo.watchPayments().first, hasLength(2));
    },
  );

  test(
    '«Оплатить»: операция-расход с суммой, счётом, категорией и отметка',
    () async {
      final int id = await repo.createPayment(draft());
      final RecurringPayment p = (await repo.findPayment(id))!;
      final PaymentMark mark = await repo.pay(
        p,
        december(id),
        date: DateTime(2026, 12, 12, 10),
      );

      final TransactionRow tx = await db.select(db.transactions).getSingle();
      expect(tx.type, EntryType.expense);
      expect(
        (tx.amountMinor, tx.accountId, tx.categoryId),
        (799000, gold, connection),
      );
      expect(tx.note, 'Интернет');
      expect(tx.date, DateTime(2026, 12, 12, 10));
      expect(mark.transactionId, tx.id);
      expect(mark.period, '2026-12');
      expect(await repo.watchMarks().first, <PaymentMark>[mark]);

      // Повторное нажатие не плодит операции.
      expect(
        await repo.pay(p, december(id), date: DateTime(2026, 12, 12)),
        mark,
      );
      expect(await db.select(db.transactions).get(), hasLength(1));
    },
  );

  test('«Это она»: отметка с найденной операцией, без новой', () async {
    final int id = await repo.createPayment(draft());
    final int txId = await db
        .into(db.transactions)
        .insert(
          TransactionsCompanion.insert(
            accountId: gold,
            amountMinor: 799000,
            type: EntryType.expense,
            date: DateTime(2026, 12, 9),
          ),
        );
    final PaymentMark mark = await repo.link(december(id), txId);
    expect(mark.transactionId, txId);
    expect(await db.select(db.transactions).get(), hasLength(1));
  });

  test('отмена: снять отметку, у «Оплатить» — и операцию', () async {
    final int id = await repo.createPayment(draft());
    final PaymentMark mark = await repo.pay(
      (await repo.findPayment(id))!,
      december(id),
      date: DateTime(2026, 12, 12),
    );
    await repo.removeMark(mark, deleteTransaction: true);
    expect(await repo.watchMarks().first, isEmpty);
    expect(await db.select(db.transactions).get(), isEmpty);
  });

  test('удалили операцию оплаты — платёж снова не оплачен', () async {
    final int id = await repo.createPayment(draft());
    final PaymentMark mark = await repo.pay(
      (await repo.findPayment(id))!,
      december(id),
      date: DateTime(2026, 12, 12),
    );
    await (db.delete(
      db.transactions,
    )..where(($TransactionsTable t) => t.id.equals(mark.transactionId!))).go();
    expect(await repo.watchMarks().first, isEmpty);
  });
}
