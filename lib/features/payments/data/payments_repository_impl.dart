import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../core/database/app_database.dart';
import '../../../core/enums.dart';
import '../domain/payment_due.dart';
import '../domain/payment_mark.dart';
import '../domain/payments_repository.dart';
import '../domain/recurring_payment.dart';
import 'payment_row_mapping.dart';

@LazySingleton(as: PaymentsRepository)
class PaymentsRepositoryImpl implements PaymentsRepository {
  PaymentsRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Stream<List<RecurringPayment>> watchPayments() => _watch(archived: false);

  @override
  Stream<List<RecurringPayment>> watchArchivedPayments() =>
      _watch(archived: true);

  Stream<List<RecurringPayment>> _watch({required bool archived}) =>
      (_db.select(_db.recurringPayments)
            ..where(
              ($RecurringPaymentsTable p) => p.isArchived.equals(archived),
            )
            ..orderBy(<OrderClauseGenerator<$RecurringPaymentsTable>>[
              ($RecurringPaymentsTable p) => OrderingTerm(expression: p.id),
            ]))
          .watch()
          .map(
            (List<RecurringPaymentRow> rows) => <RecurringPayment>[
              for (final RecurringPaymentRow r in rows) r.toDomain(),
            ],
          );

  @override
  Stream<List<PaymentMark>> watchMarks() => _db
      .select(_db.paymentMarks)
      .watch()
      .map(
        (List<PaymentMarkRow> rows) => <PaymentMark>[
          for (final PaymentMarkRow r in rows) r.toDomain(),
        ],
      );

  @override
  Future<RecurringPayment?> findPayment(int id) async =>
      (await (_db.select(_db.recurringPayments)
                ..where(($RecurringPaymentsTable p) => p.id.equals(id)))
              .getSingleOrNull())
          ?.toDomain();

  @override
  Future<int> createPayment(RecurringPayment payment) =>
      _db.into(_db.recurringPayments).insert(payment.fields);

  @override
  Future<void> updatePayment(RecurringPayment payment) =>
      _write(payment.id, payment.fields);

  @override
  Future<void> archivePayment(int id) => _write(
    id,
    const RecurringPaymentsCompanion(isArchived: Value<bool>(true)),
  );

  @override
  Future<void> restorePayment(int id) => _write(
    id,
    const RecurringPaymentsCompanion(isArchived: Value<bool>(false)),
  );

  Future<void> _write(int id, RecurringPaymentsCompanion fields) => (_db.update(
    _db.recurringPayments,
  )..where(($RecurringPaymentsTable p) => p.id.equals(id))).write(fields);

  @override
  Future<PaymentMark> pay(
    RecurringPayment payment,
    PaymentDue due, {
    required DateTime date,
  }) => _db.transaction(() async {
    final PaymentMark? existing = await _markOf(due);
    if (existing != null) return existing;
    final int txId = await _db
        .into(_db.transactions)
        .insert(
          TransactionsCompanion.insert(
            accountId: payment.accountId,
            categoryId: Value<int?>(payment.categoryId),
            amountMinor: payment.amountMinor,
            type: EntryType.expense,
            date: date,
            note: Value<String?>(payment.name),
          ),
        );
    return _insertMark(due, txId);
  });

  @override
  Future<PaymentMark> link(PaymentDue due, int transactionId) =>
      _db.transaction(
        () async => await _markOf(due) ?? await _insertMark(due, transactionId),
      );

  @override
  Future<void> removeMark(PaymentMark mark, {bool deleteTransaction = false}) =>
      _db.transaction(() async {
        await (_db.delete(
          _db.paymentMarks,
        )..where(($PaymentMarksTable m) => m.id.equals(mark.id))).go();
        final int? txId = mark.transactionId;
        if (!deleteTransaction || txId == null) return;
        await (_db.delete(
          _db.transactions,
        )..where(($TransactionsTable t) => t.id.equals(txId))).go();
      });

  Future<PaymentMark?> _markOf(PaymentDue due) async =>
      (await (_db.select(_db.paymentMarks)..where(
                ($PaymentMarksTable m) =>
                    m.paymentId.equals(due.paymentId) &
                    m.period.equals(due.period),
              ))
              .getSingleOrNull())
          ?.toDomain();

  Future<PaymentMark> _insertMark(PaymentDue due, int transactionId) async {
    final PaymentMarkRow row = await _db
        .into(_db.paymentMarks)
        .insertReturning(
          PaymentMarksCompanion.insert(
            paymentId: due.paymentId,
            period: due.period,
            transactionId: Value<int?>(transactionId),
          ),
        );
    return row.toDomain();
  }
}
