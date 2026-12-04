import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/payments/presentation/payment_form_screen.dart';
import '../../features/payments/presentation/payments_screen.dart';
import 'app_routes.dart';

/// Обязательные платежи — поверх нижней панели: открываются с главной, из
/// настроек, из календаря и по тапу на напоминание; «Назад» возвращает
/// туда, откуда пришли.
final List<RouteBase> paymentsRoutes = <RouteBase>[
  GoRoute(
    path: AppRoutes.payments,
    builder: (BuildContext context, GoRouterState state) =>
        const PaymentsScreen(),
    routes: <RouteBase>[
      GoRoute(
        path: 'new',
        builder: (BuildContext context, GoRouterState state) =>
            const PaymentFormScreen(),
      ),
      GoRoute(
        path: ':id',
        builder: (BuildContext context, GoRouterState state) =>
            PaymentFormScreen(
              paymentId: int.parse(state.pathParameters['id']!),
            ),
      ),
    ],
  ),
];
