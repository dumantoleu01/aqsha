import 'package:aqsha/core/router/app_router.dart';
import 'package:aqsha/core/router/app_routes.dart';
import 'package:aqsha/core/router/reports_tab.dart';
import 'package:aqsha/features/reports/presentation/charts/category_rank_row.dart';
import 'package:aqsha/features/reports/presentation/charts/charts_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Этап 8, фаза C: «Отчёты» — графики (C1), динамика (C2), статистика года
/// (C3), бюджеты с общим бюджетом месяца (C4), форма общего бюджета и
/// записи категории за период (тап по рейтингу).
Future<void> captureReports(
  WidgetTester tester, {
  required Future<void> Function() settle,
  required Future<void> Function(String name) capture,
}) async {
  appRouter.go(AppRoutes.reports);
  await settle();
  await capture('12-c1-charts');
  await tester.tap(find.byType(CategoryRankRow).first);
  await settle();
  await capture('13-c1-category-records');
  appRouter.pop();
  await settle();

  await tester.drag(
    find.descendant(
      of: find.byType(ChartsTab),
      matching: find.byType(PageView),
    ),
    const Offset(-300, 0),
  );
  await settle();
  await capture('14-c2-dynamics');

  await tester.tap(find.byType(Tab).at(ReportsTab.stats.index));
  await settle();
  await capture('15-c3-stats');

  await tester.tap(find.byType(Tab).at(ReportsTab.budgets.index));
  await settle();
  await capture('16-c4-budgets');
  appRouter.push(AppRoutes.overallBudget);
  await settle();
  await capture('17-c4-overall-form');
  appRouter.pop();
  await settle();
}
