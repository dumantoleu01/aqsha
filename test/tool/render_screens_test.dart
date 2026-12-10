// «Фотоаппарат» для сверки с макетами без симулятора: дашборд,
// «Операции», записи, «Отчёты», платежи, выписка по картам, «Данные» и
// блокировка в каждом
// стиле × светлая и тёмная тема,
// на экране 390×844 (iPhone 14/15) с вырезами 47 / 34, на одних и тех же
// данных (render_seed.dart, даты — от сегодняшнего дня). Платформа — iOS.
// Шрифты настоящие, из macOS: системный — Helvetica Neue (SF на Mac
// вариативный, а flutter_tester не ставит ему вес по `FontWeight`; в
// Roboto нет «₸»), Georgia, Arial Rounded, New York (фолбэк антиквы);
// значки Material — из Flutter SDK. PNG —
// build/screens/<стиль>-<тема>/NN-экран.png в масштабе 2 (780×1688):
// координаты ÷ 2 = логические пиксели.
//
// В обычном прогоне пропускается. Запуск (язык — RENDER_LOCALE, по
// умолчанию ru):
//   RENDER=1 flutter test test/tool/render_screens_test.dart
@TestOn('vm')
library;

import 'dart:io';
import 'dart:ui' as ui;

import 'package:aqsha/features/accounts/presentation/widgets/account_form_body.dart';
import 'package:aqsha/core/calendar/calendar_month.dart';
import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/locale/locale_cubit.dart';
import 'package:aqsha/core/router/app_router.dart';
import 'package:aqsha/core/router/app_routes.dart';
import 'package:aqsha/core/scene/live_effects_cubit.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/skin_cubit.dart';
import 'package:aqsha/core/theme/theme_cubit.dart';
import 'package:aqsha/features/app_lock/data/app_lock_settings_repository_impl.dart';
import 'package:aqsha/features/app_lock/presentation/cubit/app_lock_cubit.dart';
import 'package:aqsha/features/data_transfer/domain/table_file_gateway.dart';
import 'package:aqsha/features/transactions/presentation/widgets/filter_chip_button.dart';
import 'package:aqsha/features/transactions/presentation/widgets/month_calendar_grid.dart';
import 'package:aqsha/features/transactions/presentation/widgets/month_picker_cell.dart';
import 'package:aqsha/features/transactions/presentation/widgets/month_title.dart';
import 'package:aqsha/main.dart';
import 'package:drift/drift.dart' hide Column;
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/app_lock/fake_device_authenticator.dart';
import 'render_fonts.dart';
import 'render_live.dart';
import 'render_payments.dart';
import 'render_reports.dart';
import 'render_seed.dart';
import 'render_seed_payments.dart';
import 'render_statement.dart';
import 'render_trust.dart';

final bool _enabled = Platform.environment['RENDER'] == '1';
final String _locale = Platform.environment['RENDER_LOCALE'] ?? 'ru';

/// Шрифты, которые нашлись (для подписи в выводе).
List<String> _loadedFonts = <String>[];

/// Рассрочка из сида платежей — для кадра формы (D2).
int _installmentId = 0;

void main() {
  setUpAll(() async {
    if (_enabled) _loadedFonts = await loadRenderFonts();
  });

  for (final AppSkin skin in AppSkin.values) {
    for (final Brightness brightness in Brightness.values) {
      // «Қара» и «Жаңа жыл» — только тёмные: светлый кадр был бы копией.
      if (skin.brightnessFor(brightness) != brightness) continue;
      final String dir = '${skin.name}-${brightness.name}';
      testWidgets('рендер $dir', (WidgetTester tester) async {
        _phone(tester);
        debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
        // Снег и искры — неподвижным кадром: без тикера кадр «досыпается».
        ambientFrozenForTests = true;
        addTearDown(() => ambientFrozenForTests = false);
        final SharedPreferences prefs = await _setUp(tester, skin, brightness);
        DateTime now = DateTime.now();
        final FakeDeviceAuthenticator auth = FakeDeviceAuthenticator();
        final AppLockCubit lock = AppLockCubit(
          auth,
          AppLockSettingsRepositoryImpl(prefs),
          clock: () => now,
        );
        await tester.pumpWidget(
          AqshaApp(
            localeCubit: LocaleCubit(prefs),
            themeCubit: ThemeCubit(prefs),
            skinCubit: SkinCubit(prefs),
            appLockCubit: lock,
            liveEffectsCubit: LiveEffectsCubit(prefs),
          ),
        );
        debugDisableShadows = false;
        await _settle(tester);
        await _capture(tester, dir, '01-dashboard');
        // Этап 9: «Записано» в «живых» стилях.
        if (skin.isLive) {
          await captureSaved(
            tester,
            capture: (String name) => _capture(tester, dir, name),
          );
        }
        appRouter.go('/transactions');
        await _settle(tester);
        // Фаза B, B1: месяц в шапке, итоги, дни, нижняя панель с «+».
        await _capture(tester, dir, '02-operations');
        appRouter.go('/settings/skin');
        await _settle(tester);
        await _capture(tester, dir, '03-style');
        await _captureEditing(tester, dir);
        await _captureRecords(tester, dir);
        await captureReports(
          tester,
          settle: () => _settle(tester),
          capture: (String name) => _capture(tester, dir, name),
        );
        await capturePayments(
          tester,
          installmentId: _installmentId,
          settle: () => _settle(tester),
          capture: (String name) => _capture(tester, dir, name),
        );
        await captureStatementCards(
          tester,
          settle: () => _settle(tester),
          capture: (String name) => _capture(tester, dir, name),
        );
        await captureTrust(
          tester,
          lock: lock,
          auth: auth,
          advanceClock: (Duration d) => now = now.add(d),
          settle: () => _settle(tester),
          capture: (String name) => _capture(tester, dir, name),
        );
        debugDisableShadows = true;

        appRouter.go('/dashboard');
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 1));
        await getIt<AppDatabase>().close();
        await getIt.reset();
        debugDefaultTargetPlatformOverride = null;
      }, skip: !_enabled);
    }
  }

  tearDownAll(() {
    if (_enabled) debugPrint('Шрифты: ${_loadedFonts.join(', ')}');
  });
}

/// Этап 8, фаза A: правка операции и перевода, режим выбора, правка счёта.
Future<void> _captureEditing(WidgetTester tester, String dir) async {
  final AppDatabase db = getIt<AppDatabase>();
  Future<int> idOf(EntryType type) async => (await tester.runAsync(
    () =>
        (db.select(db.transactions)
              ..where(($TransactionsTable t) => t.type.equalsValue(type))
              ..orderBy(<OrderClauseGenerator<$TransactionsTable>>[
                ($TransactionsTable t) =>
                    OrderingTerm(expression: t.date, mode: OrderingMode.desc),
              ])
              ..limit(1))
            .getSingle(),
  ))!.id;

  appRouter.go('/transactions/${await idOf(EntryType.expense)}');
  await _settle(tester);
  await _capture(tester, dir, '04-tx-edit');
  appRouter.go('/transactions/${await idOf(EntryType.transfer)}');
  await _settle(tester);
  await _capture(tester, dir, '05-tx-transfer');

  appRouter.go('/transactions');
  await _settle(tester);
  // Перевод с заметкой: заголовок — заметка.
  await tester.longPress(find.text('на мелочи'));
  await tester.pump();
  // Вторая запись — любая другая (в какой строке «на мелочи», зависит от
  // даты сида).
  final Finder tiles = find.byType(ListTile);
  final Element held = find
      .ancestor(of: find.text('на мелочи'), matching: tiles)
      .evaluate()
      .first;
  await tester.tap(
    tiles.at(tiles.evaluate().toList().indexWhere((Element e) => e != held)),
  );
  await _settle(tester);
  await _capture(tester, dir, '06-selection');
  await tester.tap(find.byIcon(Icons.close));
  await _settle(tester);

  appRouter.go('/settings/accounts/1');
  await _settle(tester);
  await _capture(tester, dir, '07-account-edit');
  // Этап 15: окно «Удалить счёт».
  await tester.scrollUntilVisible(
    find.text('Удалить счёт'),
    200,
    scrollable: find
        .descendant(
          of: find.byType(AccountFormBody),
          matching: find.byType(Scrollable),
        )
        .first,
  );
  await tester.tap(find.text('Удалить счёт'));
  await _settle(tester);
  await _capture(tester, dir, '33-15-account-delete');
  await tester.tap(find.text('Отмена'));
  await _settle(tester);
}

/// Этап 8, фаза B: выбор месяца (B2), поиск «такси» с фильтром «Источник:
/// Apple Pay» (B3), календарь месяца и шторка дня (B4).
Future<void> _captureRecords(WidgetTester tester, String dir) async {
  appRouter.go('/transactions');
  await _settle(tester);
  await tester.tap(find.byType(MonthTitle));
  await _settle(tester);
  await _capture(tester, dir, '08-b2-month-picker');
  Navigator.of(tester.element(find.byType(MonthPickerCell).first)).pop();
  await _settle(tester);

  appRouter.push(AppRoutes.search);
  await _settle(tester);
  await tester.enterText(find.byType(TextField), 'такси');
  await _settle(tester);
  await tester.tap(find.byType(FilterChipButton).at(3)); // «Источник»
  await _settle(tester);
  await tester.tap(find.text('Apple Pay'));
  await tester.tap(find.byType(FilledButton).last); // «Готово»
  await _settle(tester);
  await _capture(tester, dir, '09-b3-search');
  appRouter.pop();
  await _settle(tester);

  final DateTime today = DateTime.now();
  appRouter.push(AppRoutes.calendar(CalendarMonth.of(today)));
  await _settle(tester);
  await _capture(tester, dir, '10-b4-calendar');
  await tester.tap(find.byKey(MonthCalendarGrid.dayKey(today.day)));
  await _settle(tester);
  await _capture(tester, dir, '11-b4-day-sheet');
  Navigator.of(tester.element(find.byType(MonthCalendarGrid))).pop();
  await _settle(tester);
  appRouter.pop();
  await _settle(tester);
  await _captureAccountFilter(tester, dir);
}

/// Этап 14: «Операции» по одному счёту — «Счёт: Kaspi Gold ✕» и остаток.
Future<void> _captureAccountFilter(WidgetTester tester, String dir) async {
  appRouter.go('/transactions');
  await _settle(tester);
  await tester.tap(find.byType(FilterChipButton).first);
  await _settle(tester);
  await tester.tap(find.byType(CheckboxListTile).first);
  await tester.tap(find.byType(FilledButton).last); // «Готово»
  await _settle(tester);
  await _capture(tester, dir, '31-account-filter');
  await tester.tap(find.byIcon(Icons.close_rounded)); // «Все счета»
  await _settle(tester);
}

/// Зависимости приложения на in-memory БД с данными сида.
Future<SharedPreferences> _setUp(
  WidgetTester tester,
  AppSkin skin,
  Brightness brightness,
) async {
  SharedPreferences.setMockInitialValues(<String, Object>{
    'locale_code': _locale,
    'theme_mode': brightness.name,
    'app_skin': skin.name,
  });
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  await getIt.reset();
  getIt.registerSingleton<SharedPreferences>(prefs);
  await configureDependencies();
  getIt
    ..unregister<AppDatabase>()
    ..registerSingleton<AppDatabase>(
      AppDatabase.forTesting(NativeDatabase.memory()),
    );
  getIt
    ..unregister<TableFileGateway>()
    ..registerSingleton<TableFileGateway>(renderTableFiles(DateTime.now()));
  onboardingCompleted = true;
  await tester.runAsync(
    () => seedRenderData(
      db: getIt(),
      accounts: getIt(),
      transactions: getIt(),
      budgets: getIt(),
      today: DateTime.now(),
    ),
  );
  _installmentId = (await tester.runAsync(
    () => seedRenderPayments(
      db: getIt(),
      payments: getIt(),
      transactions: getIt(),
      today: DateTime.now(),
    ),
  ))!;
  return prefs;
}

/// Экран iPhone 14/15: 390×844, плотность 3, вырезы 47 / 34.
void _phone(WidgetTester tester) {
  tester.view
    ..physicalSize = const Size(390 * 3, 844 * 3)
    ..devicePixelRatio = 3
    ..padding = const FakeViewPadding(top: 47 * 3, bottom: 34 * 3)
    ..viewPadding = const FakeViewPadding(top: 47 * 3, bottom: 34 * 3);
  addTearDown(tester.view.reset);
}

/// Данные из БД приходят асинхронно (разовым запросам drift нужен
/// настоящий тик), дальше — до конца анимаций.
Future<void> _settle(WidgetTester tester) async {
  for (int i = 0; i < 5; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
  await tester.pumpAndSettle();
}

/// Кадр всего окна в PNG.
Future<void> _capture(WidgetTester tester, String dir, String name) async {
  final RenderView view = tester.binding.renderViews.first;
  final OffsetLayer layer = view.debugLayer! as OffsetLayer;
  await tester.runAsync(() async {
    final ui.Image image = await layer.toImage(
      view.paintBounds,
      pixelRatio: 2 / 3,
    );
    final ByteData? png = await image.toByteData(
      format: ui.ImageByteFormat.png,
    );
    image.dispose();
    File('build/screens/$dir/$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(png!.buffer.asUint8List());
  });
}
