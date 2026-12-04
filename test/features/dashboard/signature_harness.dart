import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/core/theme/skin_tokens.dart';
import 'package:aqsha/features/budgets/domain/budget_progress.dart';
import 'package:aqsha/features/dashboard/domain/category_spending.dart';
import 'package:aqsha/features/dashboard/domain/month_overview.dart';
import 'package:aqsha/features/dashboard/domain/period_summary.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Пятница, 4 декабря 2026, день.
final DateTime signatureToday = DateTime(2026, 12, 4, 14, 32);

/// Сводка декабря: траты по числам (тиыны), бюджеты (категория → месячный
/// лимит), доход месяца и траты по категориям.
MonthOverview signatureOverview({
  Map<int, int> byDay = const <int, int>{1: 100000, 4: 50000},
  Map<int, int> budgets = const <int, int>{},
  int incomeMinor = 0,
  Map<int, int> byCategory = const <int, int>{},
}) {
  final int spent = byDay.values.fold(0, (int a, int b) => a + b);
  return MonthOverview.build(
    today: signatureToday,
    month: PeriodSummary(
      incomeMinor: incomeMinor,
      expenseMinor: spent,
      expenseByCategory: <CategorySpending>[
        for (final MapEntry<int, int> c in byCategory.entries)
          CategorySpending(
            categoryId: c.key,
            nameRu: 'Кат ${c.key}',
            iconCodePoint: Icons.shopping_cart.codePoint,
            colorValue: 0xFF4CAF50,
            totalMinor: c.value,
          ),
      ],
      expenseByDate: <DateTime, int>{
        for (final MapEntry<int, int> d in byDay.entries)
          DateTime(2026, 12, d.key): d.value,
      },
    ),
    previousMonthExpenseMinor: 0,
    budgets: <BudgetProgress>[
      for (final MapEntry<int, int> b in budgets.entries)
        BudgetProgress(
          id: b.key,
          categoryId: b.key,
          period: BudgetPeriod.month,
          limitMinor: b.value,
          spentMinor: 0,
        ),
    ],
  );
}

/// Блок [child] в теме стиля [skin] (ru), с прокруткой.
Future<void> pumpSignature(
  WidgetTester tester,
  AppSkin skin,
  Widget child, {
  bool reduceMotion = false,
}) async {
  await tester.binding.setSurfaceSize(const Size(390, 1400));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.of(skin, Brightness.light),
      locale: const Locale('ru'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      builder: (BuildContext context, Widget? app) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: reduceMotion),
        child: app!,
      ),
      home: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: child,
        ),
      ),
    ),
  );
}

SkinTokens tokensOf(AppSkin skin) =>
    AppTheme.of(skin, Brightness.light).extension<SkinTokens>()!;

/// Текст суммы: `Money.format` ставит неразрывные пробелы.
Finder findMoneyText(String pattern) =>
    find.textContaining(RegExp(pattern.replaceAll(' ', r'\s')));

Color? textColor(WidgetTester tester, Finder finder) =>
    tester.widget<Text>(finder).style?.color;
