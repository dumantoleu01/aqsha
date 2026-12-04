import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/payments/domain/free_until_payday.dart';
import 'package:aqsha/features/payments/domain/payday.dart';
import 'package:aqsha/features/payments/domain/payment_mark.dart';
import 'package:aqsha/features/payments/domain/payment_schedule.dart';
import 'package:aqsha/features/payments/domain/payment_timeline.dart';
import 'package:aqsha/features/payments/domain/recurring_payment.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:flutter_test/flutter_test.dart';

final DateTime today = DateTime(2026, 12, 12, 9, 41);

TransactionListItem income(DateTime date, int tenge) => TransactionListItem(
  id: date.millisecondsSinceEpoch,
  amountMinor: tenge * 100,
  type: EntryType.income,
  date: date,
  accountName: 'Kaspi Gold',
);

PaymentTimeline monthly(
  int id,
  int day,
  int tenge, {
  List<String> paid = const <String>[],
}) => PaymentTimeline(
  payment: RecurringPayment(
    id: id,
    name: 'p$id',
    kind: PaymentKind.other,
    amountMinor: tenge * 100,
    accountId: 1,
    schedule: PaymentSchedule.monthly(day),
    startDate: DateTime(2026, 12, 1),
  ),
  marks: <PaymentMark>[
    for (final String p in paid)
      PaymentMark(id: id, paymentId: id, period: p, paidAt: today),
  ],
);

void main() {
  group('угадать день зарплаты', () {
    test('самый частый день самого крупного дохода месяца за 3 месяца', () {
      expect(
        guessPayday(<TransactionListItem>[
          income(DateTime(2026, 9, 24), 450000),
          income(DateTime(2026, 10, 10), 100000), // аванс — меньше
          income(DateTime(2026, 10, 25), 450000),
          income(DateTime(2026, 11, 25), 450000),
          income(DateTime(2026, 12, 1), 20000),
        ], today: today),
        25,
      );
    });

    test('поровну — день последнего месяца', () {
      expect(
        guessPayday(<TransactionListItem>[
          income(DateTime(2026, 10, 5), 300000),
          income(DateTime(2026, 11, 7), 300000),
        ], today: today),
        7,
      );
    });

    test('доходов нет (или старше 3 месяцев) — 1-е число', () {
      expect(guessPayday(const <TransactionListItem>[], today: today), 1);
      expect(
        guessPayday(<TransactionListItem>[
          income(DateTime(2026, 8, 25), 450000),
        ], today: today),
        1,
      );
    });
  });

  group('следующая зарплата', () {
    test('позже сегодня; сегодня или прошла — в следующем месяце', () {
      expect(nextPayday(25, today), DateTime(2026, 12, 25));
      expect(nextPayday(12, today), DateTime(2027, 1, 12));
      expect(nextPayday(10, today), DateTime(2027, 1, 10));
    });

    test('31-е в феврале — последний день', () {
      expect(nextPayday(31, DateTime(2027, 2, 5)), DateTime(2027, 2, 28));
    });
  });

  group('свободно до зарплаты', () {
    test('на счетах минус неоплаченные платежи до зарплаты, ≈ в день', () {
      final FreeUntilPayday free = FreeUntilPayday.compute(
        today: today,
        payday: DateTime(2026, 12, 25),
        balanceMinor: 14194000,
        timelines: <PaymentTimeline>[
          monthly(1, 9, 7990), // просрочен — тоже до зарплаты
          monthly(2, 10, 45000, paid: <String>['2026-12']),
          monthly(3, 15, 28700),
          monthly(4, 20, 41650),
          monthly(5, 28, 1490), // после зарплаты
        ],
      );
      expect(free.obligationsMinor, 7834000);
      expect(free.obligationAmounts, <int>[799000, 2870000, 4165000]);
      expect(free.freeMinor, 6360000);
      expect(free.daysLeft, 13);
      expect(free.perDayMinor, 6360000 ~/ 13);
      expect(free.freeShare, closeTo(6360000 / 14194000, 1e-9));
    });

    test('не хватает — свободно меньше нуля, в день 0', () {
      final FreeUntilPayday free = FreeUntilPayday.compute(
        today: today,
        payday: DateTime(2026, 12, 25),
        balanceMinor: 1000000,
        timelines: <PaymentTimeline>[monthly(1, 20, 41650)],
      );
      expect(free.freeMinor, -3165000);
      expect(free.perDayMinor, 0);
      expect(free.freeShare, 0);
    });
  });
}
