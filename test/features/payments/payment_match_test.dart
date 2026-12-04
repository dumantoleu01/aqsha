import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/payments/domain/payment_mark.dart';
import 'package:aqsha/features/payments/domain/payment_match.dart';
import 'package:aqsha/features/payments/domain/payment_schedule.dart';
import 'package:aqsha/features/payments/domain/payment_timeline.dart';
import 'package:aqsha/features/payments/domain/recurring_payment.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:flutter_test/flutter_test.dart';

const int beelineAccount = 1;
const int connection = 8;

PaymentTimeline internet({
  int id = 1,
  int day = 9,
  List<PaymentMark> marks = const <PaymentMark>[],
}) => PaymentTimeline(
  payment: RecurringPayment(
    id: id,
    name: 'Интернет',
    kind: PaymentKind.utility,
    amountMinor: 799000,
    accountId: beelineAccount,
    categoryId: connection,
    schedule: PaymentSchedule.monthly(day),
    startDate: DateTime(2026, 12, 1),
  ),
  marks: marks,
);

TransactionListItem spend(
  int id, {
  int amount = 799000,
  DateTime? date,
  int accountId = beelineAccount,
  int? categoryId,
  EntryType type = EntryType.expense,
}) => TransactionListItem(
  id: id,
  amountMinor: amount,
  type: type,
  date: date ?? DateTime(2026, 12, 9, 11),
  accountName: 'Kaspi Gold',
  accountId: accountId,
  categoryId: categoryId,
  merchant: 'BEELINE',
);

final DateTime today = DateTime(2026, 12, 12, 10);

Map<int, PaymentMatch> find(
  List<PaymentTimeline> timelines,
  List<TransactionListItem> spends, {
  Set<int> linked = const <int>{},
}) => findPaymentMatches(
  timelines: timelines,
  expenses: spends,
  linkedTransactionIds: linked,
  today: today,
);

void main() {
  test('та же сумма и счёт в день платежа — «Это она?»', () {
    final Map<int, PaymentMatch> m = find(
      <PaymentTimeline>[internet()],
      <TransactionListItem>[spend(10)],
    );
    expect(m[1]?.transaction.id, 10);
    expect(m[1]?.due.date, DateTime(2026, 12, 9));
  });

  test('сумма ±2 %: 8 100 ₸ — да, 8 200 ₸ — нет', () {
    expect(
      find(
        <PaymentTimeline>[internet()],
        <TransactionListItem>[spend(10, amount: 810000)],
      ),
      hasLength(1),
    );
    expect(
      find(
        <PaymentTimeline>[internet()],
        <TransactionListItem>[spend(10, amount: 820000)],
      ),
      isEmpty,
    );
  });

  test('окно ±3 дня от даты платежа', () {
    expect(
      find(
        <PaymentTimeline>[internet()],
        <TransactionListItem>[spend(10, date: DateTime(2026, 12, 6, 23))],
      ),
      hasLength(1),
    );
    expect(
      find(
        <PaymentTimeline>[internet()],
        <TransactionListItem>[spend(10, date: DateTime(2026, 12, 5, 23))],
      ),
      isEmpty,
    );
  });

  test('другой счёт подходит, только если та же категория', () {
    expect(
      find(
        <PaymentTimeline>[internet()],
        <TransactionListItem>[spend(10, accountId: 2)],
      ),
      isEmpty,
    );
    expect(
      find(
        <PaymentTimeline>[internet()],
        <TransactionListItem>[spend(10, accountId: 2, categoryId: connection)],
      ),
      hasLength(1),
    );
  });

  test('не предлагает: уже связанную операцию, доход и оплаченный платёж', () {
    expect(
      find(
        <PaymentTimeline>[internet()],
        <TransactionListItem>[spend(10)],
        linked: <int>{10},
      ),
      isEmpty,
    );
    expect(
      find(
        <PaymentTimeline>[internet()],
        <TransactionListItem>[spend(10, type: EntryType.income)],
      ),
      isEmpty,
    );
    final PaymentTimeline paid = internet(
      marks: <PaymentMark>[
        PaymentMark(
          id: 1,
          paymentId: 1,
          period: '2026-12',
          paidAt: DateTime(2026, 12, 9),
        ),
      ],
    );
    expect(
      find(<PaymentTimeline>[paid], <TransactionListItem>[spend(10)]),
      isEmpty,
    );
  });

  test('ближе по сумме — лучше; одна операция — одному платежу', () {
    final Map<int, PaymentMatch> m = find(
      <PaymentTimeline>[internet(), internet(id: 2, day: 10)],
      <TransactionListItem>[spend(10, amount: 805000), spend(11)],
    );
    expect(m[1]?.transaction.id, 11);
    expect(m[2]?.transaction.id, 10);
  });

  test('при равной сумме — трата той же категории, а не первая попавшаяся', () {
    final Map<int, PaymentMatch> m = find(
      <PaymentTimeline>[internet()],
      <TransactionListItem>[
        spend(10, categoryId: 1), // продукты на ту же сумму
        spend(11, categoryId: connection, amount: 805000),
      ],
    );
    expect(m[1]?.transaction.id, 11);
  });
}
