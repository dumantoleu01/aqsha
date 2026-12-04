import 'package:aqsha/core/calendar/calendar_month.dart';
import 'package:aqsha/features/payments/domain/due_payment.dart';
import 'package:aqsha/features/payments/presentation/cubit/day_payments_cubit.dart';
import 'package:aqsha/features/transactions/domain/month_calendar.dart';
import 'package:aqsha/features/transactions/presentation/cubit/month_calendar_cubit.dart';
import 'package:aqsha/features/transactions/presentation/cubit/month_calendar_state.dart';
import 'package:flutter_test/flutter_test.dart';

import 'payments_test_env.dart';

void main() {
  late PaymentsTestEnv env;

  setUp(() async {
    env = await PaymentsTestEnv.create();
    await env.monthly('Kaspi рассрочка', 20, 41650, total: 12, paidBefore: 6);
    await env.monthly('Коммуналка', 15, 28700);
  });
  tearDown(() => env.db.close());

  test('шторка дня: платежи этого дня; «Оплатить» отмечает', () async {
    final DayPaymentsCubit c = DayPaymentsCubit(
      env.payments,
      clock: PaymentsTestEnv.clock,
    )..open(DateTime(2026, 12, 20));
    final List<DuePayment> items = await c.stream.firstWhere(
      (List<DuePayment> s) => s.isNotEmpty,
    );
    expect(items.single.payment.name, 'Kaspi рассрочка');
    expect(items.single.due.number, 7);

    final Future<List<DuePayment>> paid = c.stream.firstWhere(
      (List<DuePayment> s) => s.single.due.isPaid,
    );
    await c.pay(items.single);
    expect((await paid).single.due.mark?.transactionId, isNotNull);
    await c.close();
  });

  test('календарь месяца: точки в днях платежей', () async {
    final MonthCalendarCubit c = MonthCalendarCubit(
      env.transactions,
      env.payments,
      clock: PaymentsTestEnv.clock,
    )..open(const CalendarMonth(2026, 12));
    final MonthCalendarLoaded s =
        await c.stream.firstWhere(
              (MonthCalendarState s) =>
                  s is MonthCalendarLoaded &&
                  s.calendar.days.any((CalendarDay d) => d.hasPlannedPayment),
            )
            as MonthCalendarLoaded;
    expect(
      <int>[
        for (final CalendarDay d in s.calendar.days)
          if (d.hasPlannedPayment) d.day,
      ],
      <int>[15, 20],
    );
    await c.close();
  });
}
