import 'package:aqsha/core/router/app_router.dart';
import 'package:aqsha/core/router/app_routes.dart';
import 'package:aqsha/features/transactions/presentation/widgets/month_calendar_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Этап 8, фаза D: список платежей (D1) и прокрутка до «Всех», форма
/// рассрочки (D2), главная прокручена до «Ближайших платежей» (D3 —
/// верх главной уже в 01-dashboard) и шторка дня платежа в календаре.
Future<void> capturePayments(
  WidgetTester tester, {
  required int installmentId,
  required Future<void> Function() settle,
  required Future<void> Function(String name) capture,
}) async {
  appRouter.go(AppRoutes.payments);
  await settle();
  await capture('18-d1-payments');
  await tester.drag(find.byType(ListView).last, const Offset(0, -600));
  await settle();
  await capture('19-d1-payments-all');

  appRouter.push(AppRoutes.payment(installmentId));
  await settle();
  await capture('20-d2-form');
  appRouter.pop();
  await settle();

  appRouter.go('/dashboard');
  await settle();
  await tester.drag(find.byType(ListView).first, const Offset(0, -380));
  await settle();
  await capture('21-d3-dashboard-payments');

  final DateTime today = DateTime.now();
  final DateTime due = DateTime(today.year, today.month, today.day + 8);
  if (due.month != today.month) return;
  appRouter.go(AppRoutes.payments);
  appRouter.push('/transactions/calendar');
  await settle();
  await tester.tap(find.byKey(MonthCalendarGrid.dayKey(due.day)));
  await settle();
  await capture('22-d-calendar-payment-sheet');
}
