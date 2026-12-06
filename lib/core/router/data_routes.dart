import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/backup/presentation/backup_screen.dart';
import '../../features/data_transfer/presentation/table_import_screen.dart';
import '../../features/data_transfer/presentation/data_screen.dart';
import 'app_routes.dart';

/// «Настройки → Данные» (E2): экспорт и импорт CSV, резервная копия —
/// поверх нижней панели (как в макете, и «+» не перекрывает кнопку
/// импорта); «Назад» возвращает в настройки.
final List<RouteBase> dataRoutes = <RouteBase>[
  GoRoute(
    path: AppRoutes.data,
    builder: (BuildContext context, GoRouterState state) => const DataScreen(),
    routes: <RouteBase>[
      GoRoute(
        path: 'import',
        builder: (BuildContext context, GoRouterState state) =>
            const TableImportScreen(),
      ),
      GoRoute(
        path: 'backup',
        builder: (BuildContext context, GoRouterState state) =>
            const BackupScreen(),
      ),
    ],
  ),
];
