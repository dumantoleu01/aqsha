import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/payments/domain/payment_due.dart';
import 'package:aqsha/features/payments/domain/payment_input.dart';
import 'package:aqsha/features/payments/domain/payment_schedule.dart';
import 'package:aqsha/features/payments/domain/recurring_payment.dart';
import 'package:aqsha/features/payments/domain/reminder_scheduler.dart';
import 'package:aqsha/features/payments/presentation/cubit/payment_form_cubit.dart';
import 'package:aqsha/features/payments/presentation/cubit/payment_form_state.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_reminder_scheduler.dart';
import 'payments_test_env.dart';

void main() {
  late PaymentsTestEnv env;
  late FakeReminderScheduler scheduler;

  setUp(() async {
    env = await PaymentsTestEnv.create();
    scheduler = FakeReminderScheduler();
  });
  tearDown(() => env.db.close());

  Future<PaymentFormCubit> open({int? id}) async {
    final PaymentFormCubit c = PaymentFormCubit(
      env.payments,
      env.accounts,
      env.categories,
      scheduler,
      clock: PaymentsTestEnv.clock,
    );
    await c.load(paymentId: id);
    return c;
  }

  PaymentFormReady ready(PaymentFormCubit c) => c.state as PaymentFormReady;

  test(
    'новый: рассрочка, каждое 12-е с сегодня, 12 платежей, за день',
    () async {
      final PaymentFormCubit c = await open();
      final PaymentInput i = ready(c).input;
      expect(i.kind, PaymentKind.installment);
      expect(i.schedule, const PaymentSchedule.monthly(12));
      expect(i.startDate, DateTime(2026, 12, 12));
      expect((i.totalCount, i.paidCount), (12, 0));
      expect(i.accountId, env.gold);
      expect(i.reminder, PaymentReminder.dayBefore);
      await c.close();
    },
  );

  test('без названия или суммы — не сохраняет', () async {
    final PaymentFormCubit c = await open();
    await c.save(name: '  ', amountText: '41650');
    expect(ready(c).error, PaymentInputError.name);
    await c.save(name: 'iPhone 15', amountText: '0');
    expect(ready(c).error, PaymentInputError.amount);
    expect(await env.payments.watchPayments().first, isEmpty);
    await c.close();
  });

  test('сохраняет рассрочку: 6 из 12 уже оплачено, каждое 20-е', () async {
    final PaymentFormCubit c = await open();
    c
      ..setSchedule(const PaymentSchedule.monthly(20))
      ..setPaidCount(6)
      ..setCategory(env.connection);
    await c.save(name: ' iPhone 15 · Kaspi ', amountText: '41 650');
    expect(c.state, isA<PaymentFormDone>());
    final RecurringPayment p =
        (await env.payments.watchPayments().first).single;
    expect(p.name, 'iPhone 15 · Kaspi');
    expect(p.amountMinor, 4165000);
    expect((p.totalCount, p.paidBeforeCount), (12, 6));
    expect(p.schedule, const PaymentSchedule.monthly(20));
    expect(p.categoryId, env.connection);
    await c.close();
  });

  test('подписка — без числа платежей', () async {
    final PaymentFormCubit c = await open();
    c.setKind(PaymentKind.subscription);
    expect(ready(c).input.totalCount, isNull);
    c.setKind(PaymentKind.loan);
    expect(ready(c).input.totalCount, 12);
    await c.close();
  });

  test(
    'правка: «уже оплачено» = до учёта + отметки, сохраняется обратно',
    () async {
      final int id = await env.monthly(
        'Kaspi',
        20,
        41650,
        total: 12,
        paidBefore: 5,
      );
      await env.payments.pay(
        (await env.payments.findPayment(id))!,
        PaymentDue(
          paymentId: id,
          date: DateTime(2026, 12, 20),
          period: '2026-12',
        ),
        date: PaymentsTestEnv.today,
      );
      final PaymentFormCubit c = await open(id: id);
      expect(ready(c).input.paidCount, 6);
      c.setPaidCount(0); // меньше отмеченных нельзя
      expect(ready(c).input.paidCount, 1);
      c.setPaidCount(7);
      await c.save(name: 'Kaspi', amountText: '41650');
      expect((await env.payments.findPayment(id))!.paidBeforeCount, 6);
      await c.close();
    },
  );

  test(
    'первое напоминание: сначала пояснение, потом системный запрос и сохранение',
    () async {
      scheduler.current = ReminderPermission.notAsked;
      final PaymentFormCubit c = await open();
      await c.save(name: 'Интернет', amountText: '7990');
      expect(ready(c).askPermission, isTrue);
      expect(scheduler.requests, 0);
      expect(await env.payments.watchPayments().first, isEmpty);

      await c.answerPermission(allow: true);
      expect(scheduler.requests, 1);
      expect(c.state, isA<PaymentFormDone>());
      expect(await env.payments.watchPayments().first, hasLength(1));
      await c.close();
    },
  );

  test('включили напоминание, а уведомления запрещены — подсказка', () async {
    scheduler.current = ReminderPermission.denied;
    final PaymentFormCubit c = await open();
    await c.setReminder(PaymentReminder.off);
    expect(ready(c).notificationsOff, isFalse);
    await c.setReminder(PaymentReminder.threeDaysBefore);
    expect(ready(c).input.reminder, PaymentReminder.threeDaysBefore);
    expect(ready(c).notificationsOff, isTrue);
    expect(ready(c).askPermission, isFalse);
    await c.close();
  });

  test('в архив', () async {
    final int id = await env.monthly('Интернет', 9, 7990);
    final PaymentFormCubit c = await open(id: id);
    await c.archive();
    expect(c.state, isA<PaymentFormDone>());
    expect((await env.payments.findPayment(id))!.isArchived, isTrue);
    await c.close();
  });
}
