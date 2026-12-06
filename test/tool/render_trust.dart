import 'dart:convert';
import 'dart:typed_data';

import 'package:aqsha/core/router/app_router.dart';
import 'package:aqsha/core/router/app_routes.dart';
import 'package:aqsha/features/app_lock/domain/device_authenticator.dart';
import 'package:aqsha/features/app_lock/presentation/cubit/app_lock_cubit.dart';
import 'package:aqsha/features/data_transfer/domain/table_file_gateway.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../features/app_lock/fake_device_authenticator.dart';
import '../features/data_transfer/fake_table_file_gateway.dart';

/// Файл «из Monefy» для кадра сопоставления колонок: траты последних
/// недель, зарплата и строка без даты.
FakeTableFileGateway renderTableFiles(DateTime today) {
  String d(int daysAgo) {
    final DateTime x = today.subtract(Duration(days: daysAgo));
    return '${_two(x.day)}/${_two(x.month)}/${x.year}';
  }

  final List<String> rows = <String>[
    'date,account,category,amount,currency,converted amount,currency,description',
    '${d(1)},Cash,Кафе,-2500,KZT,-2500,KZT,кофе с Асель',
    '${d(1)},Kaspi Gold,Продукты,-12840,KZT,-12840,KZT,Magnum',
    '${d(2)},Kaspi Gold,Такси,-1900,KZT,-1900,KZT,до работы',
    '${d(3)},Kaspi Gold,Цветы,-8000,KZT,-8000,KZT,маме',
    '${d(5)},Kaspi Gold,Зарплата,450000,KZT,450000,KZT,',
    for (int i = 6; i < 40; i++)
      '${d(i)},Kaspi Gold,${i.isEven ? 'Продукты' : 'Кафе'},-${1500 + i * 130},KZT,-${1500 + i * 130},KZT,',
    ',Cash,Кафе,-700,KZT,-700,KZT,без даты',
  ];
  return FakeTableFileGateway(
    picked: PickedTableFile(
      name: 'monefy_${today.year}.csv',
      bytes: Uint8List.fromList(utf8.encode(rows.join('\n'))),
    ),
  );
}

/// Этап 8, фаза E: настройки с блокировкой, «Данные» (E2), сопоставление
/// колонок импорта и экран блокировки после минуты в фоне (E1).
Future<void> captureTrust(
  WidgetTester tester, {
  required AppLockCubit lock,
  required FakeDeviceAuthenticator auth,
  required void Function(Duration) advanceClock,
  required Future<void> Function() settle,
  required Future<void> Function(String name) capture,
}) async {
  // Включение проходит, а после фона проверку «отменили» — остаётся экран
  // блокировки с кнопкой.
  auth.result = DeviceAuthResult.success;
  await tester.runAsync(() => lock.setEnabled(true, reason: 'render'));
  auth.result = DeviceAuthResult.cancelled;
  appRouter.go('/settings');
  await settle();
  await tester.drag(find.byType(ListView).last, const Offset(0, -900));
  await settle();
  await capture('23-e-settings-lock');

  appRouter.push(AppRoutes.data);
  await settle();
  await capture('24-e2-data');

  appRouter.push(AppRoutes.tableImport);
  await settle();
  await capture('25-e2-import-mapping');
  await tester.drag(find.byType(ListView).last, const Offset(0, -900));
  await settle();
  await capture('26-e2-import-preview');

  // Ушли в переключатель приложений: суммы закрыты заглушкой.
  tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
  await tester.pump();
  await tester.pump();
  await capture('27-e1-privacy-cover');
  tester.binding
    ..handleAppLifecycleStateChanged(AppLifecycleState.hidden)
    ..handleAppLifecycleStateChanged(AppLifecycleState.paused);
  advanceClock(const Duration(minutes: 2));
  for (final AppLifecycleState s in <AppLifecycleState>[
    AppLifecycleState.hidden,
    AppLifecycleState.inactive,
    AppLifecycleState.resumed,
  ]) {
    tester.binding.handleAppLifecycleStateChanged(s);
  }
  await settle();
  await capture('28-e1-lock');
}

String _two(int n) => n.toString().padLeft(2, '0');
