import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/money/money.dart';
import 'package:aqsha/features/payments/data/payment_reminders_sync.dart';
import 'package:aqsha/features/payments/data/payments_repository_impl.dart';
import 'package:aqsha/features/payments/domain/payment_due.dart';
import 'package:aqsha/features/payments/domain/payment_schedule.dart';
import 'package:aqsha/features/payments/domain/recurring_payment.dart';
import 'package:aqsha/features/payments/domain/reminder_scheduler.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_reminder_scheduler.dart';

/// «25 000 ₸» — с неразрывными пробелами, как в `Money.format`.
final String amount = Money(2500000).format();

void main() {
  late AppDatabase db;
  late PaymentsRepositoryImpl repo;
  late FakeReminderScheduler scheduler;
  late PaymentRemindersSync sync;
  late int gold;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = PaymentsRepositoryImpl(db);
    scheduler = FakeReminderScheduler();
    sync = PaymentRemindersSync(
      repo,
      scheduler,
      clock: () => DateTime(2026, 12, 12, 9),
    );
    gold = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi Gold', type: AccountType.card),
        );
  });
  tearDown(() async {
    await sync.stop();
    await db.close();
  });

  Future<int> iphone() => repo.createPayment(
    RecurringPayment(
      id: 0,
      name: 'Kaspi рассрочка iPhone 15',
      kind: PaymentKind.installment,
      amountMinor: 2500000,
      accountId: gold,
      schedule: const PaymentSchedule.monthly(13),
      startDate: DateTime(2026, 12, 1),
      totalCount: 12,
      reminder: PaymentReminder.dayBefore,
    ),
  );

  test('при запуске: «Завтра: … — 25 000 ₸» в 10:00 на 60 дней', () async {
    await iphone();
    final Future<List<ReminderNotification>> first = scheduler.plans.first;
    sync.start();
    final List<ReminderNotification> plan = await first;
    expect(plan.map((ReminderNotification n) => n.fireAt), <DateTime>[
      DateTime(2026, 12, 12, 10),
      DateTime(2027, 1, 12, 10),
    ]);
    expect(plan.first.title, 'Завтра: Kaspi рассрочка iPhone 15 — $amount');
    expect(plan.first.body, 'Нажмите, чтобы открыть платежи');
    expect(plan.map((ReminderNotification n) => n.id).toSet(), hasLength(2));
  });

  test('оплатили — напоминание об этом платеже снимается', () async {
    final int id = await iphone();
    sync.start();
    await scheduler.plans.first;
    final Future<List<ReminderNotification>> next = scheduler.plans.firstWhere(
      (List<ReminderNotification> p) => p.length == 1,
    );
    await repo.pay(
      (await repo.findPayment(id))!,
      PaymentDue(
        paymentId: id,
        date: DateTime(2026, 12, 13),
        period: '2026-12',
      ),
      date: DateTime(2026, 12, 12, 9),
    );
    expect((await next).single.fireAt, DateTime(2027, 1, 12, 10));
  });

  test('язык меняется — тексты по-казахски', () async {
    await iphone();
    sync.start();
    await scheduler.plans.first;
    final Future<List<ReminderNotification>> next = scheduler.plans.first;
    sync.setLanguage('kk');
    expect(
      (await next).first.title,
      'Ертең: Kaspi рассрочка iPhone 15 — $amount',
    );
  });
}
