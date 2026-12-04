import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/router/payments_routes.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/features/payments/domain/reminder_scheduler.dart';
import 'package:aqsha/features/payments/presentation/cubit/payment_form_cubit.dart';
import 'package:aqsha/features/payments/presentation/cubit/payments_cubit.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'fake_reminder_scheduler.dart';
import 'payments_test_env.dart';

void main() {
  late PaymentsTestEnv env;
  late FakeReminderScheduler scheduler;

  setUp(() async {
    env = await PaymentsTestEnv.create();
    scheduler = FakeReminderScheduler(current: ReminderPermission.notAsked);
    await getIt.reset();
    getIt
      ..registerFactory<PaymentsCubit>(
        () => PaymentsCubit(
          env.payments,
          env.transactions,
          env.categories,
          clock: PaymentsTestEnv.clock,
        ),
      )
      ..registerFactory<PaymentFormCubit>(
        () => PaymentFormCubit(
          env.payments,
          env.accounts,
          env.categories,
          scheduler,
          clock: PaymentsTestEnv.clock,
        ),
      );
  });

  tearDown(() async {
    await getIt.reset();
    await env.db.close();
  });

  Future<void> settle(WidgetTester tester) async {
    for (int i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 10)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.pumpAndSettle();
  }

  Future<void> pump(WidgetTester tester, String location) async {
    await tester.binding.setSurfaceSize(const Size(390, 1400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final GoRouter router = GoRouter(
      initialLocation: location,
      routes: paymentsRoutes,
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.of(AppSkin.tun, Brightness.light),
        locale: const Locale('ru'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        routerConfig: router,
      ),
    );
    await settle(tester);
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('D1: группы, «Это она» и «Оплатить» с отменой', (
    WidgetTester tester,
  ) async {
    await tester.runAsync(() async {
      await env.monthly('Интернет', 9, 7990);
      await env.monthly('Kaspi рассрочка', 20, 41650, total: 12, paidBefore: 6);
      await env.spend(DateTime(2026, 12, 9, 11), 7990, merchant: 'BEELINE');
    });
    await pump(tester, '/payments');

    expect(find.text('Осталось оплатить в этом месяце'), findsOneWidget);
    expect(find.text('СКОРО'), findsOneWidget);
    expect(find.text('ВСЕ ПЛАТЕЖИ'), findsOneWidget);
    expect(find.textContaining('Нашли трату BEELINE'), findsOneWidget);
    expect(find.text('6 из 12'), findsNWidgets(2)); // «Скоро» и «Все»
    expect(find.textContaining('7-й из 12'), findsOneWidget);

    await tester.tap(find.text('Это она'));
    await settle(tester);
    expect(find.text('Оплачено: Интернет'), findsOneWidget);
    expect(find.text('ОПЛАЧЕНО В ЭТОМ МЕСЯЦЕ'), findsOneWidget);

    await tester.tap(find.text('Оплатить'));
    await settle(tester);
    expect(find.text('Оплачено: Kaspi рассрочка'), findsOneWidget);
    expect(find.text('7 из 12'), findsWidgets);

    await tester.tap(find.text('Отменить'));
    await settle(tester);
    expect(find.text('6 из 12'), findsWidgets);
    final List<TransactionRow> txs =
        await tester.runAsync(() => env.db.select(env.db.transactions).get()) ??
        <TransactionRow>[];
    expect(txs, hasLength(1)); // осталась только трата BEELINE
    await unmount(tester);
  });

  testWidgets('D2: первое напоминание — пояснение, «Разрешить» — запрос', (
    WidgetTester tester,
  ) async {
    await pump(tester, '/payments/new');

    expect(find.text('Рассрочка'), findsOneWidget);
    expect(find.text('каждое 12-е'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, 'iPhone 15 · Kaspi');
    await tester.enterText(find.byType(TextField).at(1), '41650');
    await tester.pump();
    expect(find.textContaining(RegExp(r'осталось 499\s800')), findsOneWidget);

    await tester.tap(find.text('Сохранить'));
    await settle(tester);
    expect(find.text('Напоминания о платежах'), findsOneWidget);
    expect(scheduler.requests, 0);

    await tester.tap(find.text('Разрешить'));
    await settle(tester);
    expect(scheduler.requests, 1);
    final List<RecurringPaymentRow> saved =
        await tester.runAsync(
          () => env.db.select(env.db.recurringPayments).get(),
        ) ??
        <RecurringPaymentRow>[];
    expect(saved.single.name, 'iPhone 15 · Kaspi');
    expect(saved.single.reminder, PaymentReminder.dayBefore);
    await unmount(tester);
  });
}
