import 'package:aqsha/core/calendar/calendar_month.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/payments/domain/due_payment.dart';
import 'package:aqsha/features/payments/domain/payment_mark.dart';
import 'package:aqsha/features/payments/domain/payment_schedule.dart';
import 'package:aqsha/features/payments/domain/payment_timeline.dart';
import 'package:aqsha/features/payments/domain/payments_overview.dart';
import 'package:aqsha/features/payments/domain/recurring_payment.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:flutter_test/flutter_test.dart';

final DateTime today = DateTime(2026, 12, 12, 9, 41);

RecurringPayment p(
  int id,
  String name,
  PaymentSchedule schedule,
  int tenge, {
  int? total,
  int paidBefore = 0,
}) => RecurringPayment(
  id: id,
  name: name,
  kind: PaymentKind.other,
  amountMinor: tenge * 100,
  accountId: 1,
  schedule: schedule,
  startDate: DateTime(2026, 12, 1),
  totalCount: total,
  paidBeforeCount: paidBefore,
);

/// Макет D1 на 12 декабря.
final List<RecurringPayment> payments = <RecurringPayment>[
  p(1, 'Интернет', const PaymentSchedule.monthly(9), 7990),
  p(2, 'Садик «Балапан»', const PaymentSchedule.monthly(10), 45000),
  p(3, 'Коммуналка', const PaymentSchedule.monthly(15), 28700),
  p(
    4,
    'Kaspi рассрочка',
    const PaymentSchedule.monthly(20),
    41650,
    total: 12,
    paidBefore: 6,
  ),
  p(5, 'iCloud+ 200 ГБ', const PaymentSchedule.monthly(28), 1490),
  p(6, 'Страховка', const PaymentSchedule.yearly(month: 3, day: 5), 60000),
];

final List<PaymentMark> marks = <PaymentMark>[
  PaymentMark(
    id: 1,
    paymentId: 2,
    period: '2026-12',
    transactionId: 50,
    paidAt: today,
  ),
];

PaymentsOverview build({
  List<TransactionListItem> expenses = const <TransactionListItem>[],
}) => PaymentsOverview.build(
  today: today,
  payments: payments,
  archived: const <RecurringPayment>[],
  marks: marks,
  expenses: expenses,
);

List<String> names(List<DuePayment> items) => <String>[
  for (final DuePayment i in items) i.payment.name,
];

void main() {
  test('итог месяца: осталось, всего, оплачено N из M', () {
    final PaymentsOverview o = build();
    expect(o.monthLeftMinor, 7983000);
    expect(o.monthTotalMinor, 12483000);
    expect((o.monthPaidCount, o.monthDueCount), (1, 5));
  });

  test('«Скоро»: просроченный и ближайшие неоплаченные по дате', () {
    expect(names(build().soon), <String>[
      'Интернет',
      'Коммуналка',
      'Kaspi рассрочка',
      'iCloud+ 200 ГБ',
    ]);
    expect(build().soon.first.due.date, DateTime(2026, 12, 9));
  });

  test('«Оплачено в этом месяце» и «Все» — по ближайшей дате', () {
    final PaymentsOverview o = build();
    expect(names(o.paidThisMonth), <String>['Садик «Балапан»']);
    expect(
      <String>[for (final PaymentTimeline t in o.all) t.payment.name],
      <String>[
        'Интернет',
        'Коммуналка',
        'Kaspi рассрочка',
        'iCloud+ 200 ГБ',
        'Садик «Балапан»',
        'Страховка',
      ],
    );
  });

  test('«Это она?» — у платежа в «Скоро»; связанная трата не предлагается', () {
    TransactionListItem beeline(int id) => TransactionListItem(
      id: id,
      amountMinor: 799000,
      type: EntryType.expense,
      date: DateTime(2026, 12, 9, 12),
      accountName: 'Kaspi Gold',
      accountId: 1,
      merchant: 'BEELINE',
    );
    expect(
      build(
        expenses: <TransactionListItem>[beeline(77)],
      ).soon.first.match?.transaction.id,
      77,
    );
    expect(
      build(expenses: <TransactionListItem>[beeline(50)]).soon.first.match,
      isNull,
    );
  });

  test('конец месяца: «Скоро» захватывает неделю вперёд', () {
    final List<RecurringPayment> early = <RecurringPayment>[
      p(1, 'Аренда', const PaymentSchedule.monthly(3), 150000),
      p(2, 'Садик', const PaymentSchedule.monthly(10), 45000),
    ];
    final List<DuePayment> soon = soonDues(
      PaymentTimeline.all(early, <PaymentMark>[
        PaymentMark(id: 1, paymentId: 1, period: '2026-12', paidAt: today),
        PaymentMark(id: 2, paymentId: 2, period: '2026-12', paidAt: today),
      ]),
      DateTime(2026, 12, 29),
    );
    expect(soon.map((DuePayment d) => d.due.date), <DateTime>[
      DateTime(2027, 1, 3),
    ]);
  });

  test('дни платежей месяца — для точек календаря', () {
    expect(
      plannedDays(
        PaymentTimeline.all(payments, marks),
        const CalendarMonth(2026, 12),
      ),
      <int>{9, 10, 15, 20, 28},
    );
  });
}
