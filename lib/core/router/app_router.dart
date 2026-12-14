import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/accounts/presentation/account_form_screen.dart';
import '../../features/accounts/presentation/accounts_screen.dart';
import '../../features/budgets/presentation/budget_form_screen.dart';
import '../../features/budgets/presentation/overall_budget_form_screen.dart';
import '../../features/capture/presentation/auto_capture_screen.dart';
import '../../features/capture/presentation/ios_setup_screen.dart';
import '../../features/categories/presentation/categories_screen.dart';
import '../../features/categories/presentation/category_form_screen.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/feedback/presentation/feedback_screen.dart';
import '../../features/import/presentation/statement_import_screen.dart';
import '../../features/merchant_rules/presentation/merchant_rules_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/reports/presentation/reports_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/settings/presentation/skin_screen.dart';
import '../../features/transactions/domain/transaction_filter.dart';
import '../../features/transactions/presentation/month_calendar_screen.dart';
import '../../features/transactions/presentation/transaction_form_screen.dart';
import '../../features/transactions/presentation/transaction_search_screen.dart';
import '../../features/transactions/presentation/transactions_screen.dart';
import '../calendar/calendar_month.dart';
import 'app_routes.dart';
import 'app_shell.dart';
import 'data_routes.dart';
import 'payments_routes.dart';
import 'reports_tab.dart';

/// Выставляется в main() из сохранённого флага. false → показать онбординг.
bool onboardingCompleted = true;

/// Корневой роутер: онбординг, экраны поверх нижней панели (новая и
/// правка операции, поиск, календарь, обязательные платежи, «Данные») и
/// ShellRoute с
/// панелью на 4 ветки.
/// Старый адрес бюджетов (`/budgets`) ведёт в «Отчёты → Бюджеты».
///
/// Экраны записей — вне оболочки: `push` с любой вкладки кладёт их поверх,
/// «Назад» возвращает на ту же вкладку. Пути — прежние (`/transactions/…`).
final GoRouter appRouter = GoRouter(
  initialLocation: '/dashboard',
  redirect: (BuildContext context, GoRouterState state) {
    final bool atOnboarding = state.matchedLocation == '/onboarding';
    if (!onboardingCompleted && !atOnboarding) return '/onboarding';
    if (onboardingCompleted && atOnboarding) return '/dashboard';
    return null;
  },
  routes: <RouteBase>[
    GoRoute(
      path: '/onboarding',
      builder: (BuildContext context, GoRouterState state) =>
          const OnboardingScreen(),
    ),
    GoRoute(
      path: '/transactions/new',
      builder: (BuildContext context, GoRouterState state) =>
          const TransactionFormScreen(),
    ),
    GoRoute(
      path: '/transactions/search',
      builder: (BuildContext context, GoRouterState state) =>
          TransactionSearchScreen(
            initial: switch (state.extra) {
              final TransactionFilter filter => filter,
              _ => null,
            },
          ),
    ),
    GoRoute(
      path: '/budgets',
      redirect: (BuildContext context, GoRouterState state) =>
          state.uri.path.endsWith('/new')
          ? AppRoutes.newBudget
          : AppRoutes.reportsAt(ReportsTab.budgets),
      routes: <RouteBase>[
        GoRoute(
          path: 'new',
          redirect: (BuildContext context, GoRouterState state) =>
              AppRoutes.newBudget,
        ),
      ],
    ),
    GoRoute(
      path: '/transactions/calendar',
      builder: (BuildContext context, GoRouterState state) =>
          MonthCalendarScreen(
            month: _month(state),
            accountIds: _accountIds(state),
          ),
    ),
    _transactionEditRoute('/transactions/:id'),
    ...paymentsRoutes,
    ...dataRoutes,
    GoRoute(
      path: AppRoutes.feedback,
      builder: (BuildContext context, GoRouterState state) =>
          const FeedbackScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder:
          (
            BuildContext context,
            GoRouterState state,
            StatefulNavigationShell navigationShell,
          ) => AppShell(navigationShell: navigationShell),
      branches: <StatefulShellBranch>[
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: '/dashboard',
              builder: (BuildContext context, GoRouterState state) =>
                  const DashboardScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: '/transactions',
              builder: (BuildContext context, GoRouterState state) =>
                  TransactionsScreen(
                    openRequest: switch (state.extra) {
                      final LedgerMonthRequest request => request,
                      _ => null,
                    },
                  ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: AppRoutes.reports,
              builder: (BuildContext context, GoRouterState state) =>
                  ReportsScreen(
                    tab: ReportsTab.fromName(state.uri.queryParameters['tab']),
                  ),
              routes: <RouteBase>[
                GoRoute(
                  path: 'budgets/new',
                  builder: (BuildContext context, GoRouterState state) =>
                      const BudgetFormScreen(),
                ),
                GoRoute(
                  path: 'budgets/overall',
                  builder: (BuildContext context, GoRouterState state) =>
                      const OverallBudgetFormScreen(),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: '/settings',
              builder: (BuildContext context, GoRouterState state) =>
                  const SettingsScreen(),
              routes: <RouteBase>[
                GoRoute(
                  path: 'accounts',
                  builder: (BuildContext context, GoRouterState state) =>
                      const AccountsScreen(),
                  routes: <RouteBase>[
                    GoRoute(
                      path: 'new',
                      builder: (BuildContext context, GoRouterState state) =>
                          const AccountFormScreen(),
                    ),
                    GoRoute(
                      path: ':id',
                      builder: (BuildContext context, GoRouterState state) =>
                          AccountFormScreen(accountId: _id(state)),
                    ),
                  ],
                ),
                GoRoute(
                  path: 'categories',
                  builder: (BuildContext context, GoRouterState state) =>
                      const CategoriesScreen(),
                  routes: <RouteBase>[
                    GoRoute(
                      path: 'new',
                      builder: (BuildContext context, GoRouterState state) =>
                          const CategoryFormScreen(),
                    ),
                    GoRoute(
                      path: ':id',
                      builder: (BuildContext context, GoRouterState state) =>
                          CategoryFormScreen(categoryId: _id(state)),
                    ),
                  ],
                ),
                GoRoute(
                  path: 'import',
                  builder: (BuildContext context, GoRouterState state) =>
                      StatementImportScreen(
                        initialPdf: state.extra is Uint8List
                            ? state.extra! as Uint8List
                            : null,
                      ),
                ),
                GoRoute(
                  path: 'capture',
                  builder: (BuildContext context, GoRouterState state) =>
                      const AutoCaptureScreen(),
                  routes: <RouteBase>[
                    GoRoute(
                      path: 'setup',
                      builder: (BuildContext context, GoRouterState state) =>
                          const IosSetupScreen(),
                    ),
                    GoRoute(
                      path: 'places',
                      builder: (BuildContext context, GoRouterState state) =>
                          const MerchantRulesScreen(),
                    ),
                    // Правка оплаты из «Новых оплат» — в своей ветке, чтобы
                    // «Назад» вернул к оплатам.
                    _transactionEditRoute('payment/:id'),
                  ],
                ),
                GoRoute(
                  path: 'skin',
                  builder: (BuildContext context, GoRouterState state) =>
                      const SkinScreen(),
                ),
                // Старый адрес резервной копии — теперь внутри «Данных».
                GoRoute(
                  path: 'backup',
                  redirect: (BuildContext context, GoRouterState state) =>
                      AppRoutes.backup,
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);

/// Месяц из `?month=2026-12`; нет или не разобрать — текущий.
CalendarMonth _month(GoRouterState state) =>
    CalendarMonth.tryParse(state.uri.queryParameters['month']) ??
    CalendarMonth.of(DateTime.now());

/// `?accounts=2,5` → {2, 5}; нет или мусор — пусто (все счета).
Set<int> _accountIds(GoRouterState state) => <int>{
  for (final String id in (state.uri.queryParameters['accounts'] ?? '').split(
    ',',
  ))
    ?int.tryParse(id),
};

/// Правка операции: `/transactions/:id` и `/settings/capture/payment/:id`.
GoRoute _transactionEditRoute(String path) => GoRoute(
  path: path,
  builder: (BuildContext context, GoRouterState state) =>
      TransactionFormScreen(transactionId: _id(state)),
);

int _id(GoRouterState state) => int.parse(state.pathParameters['id']!);
