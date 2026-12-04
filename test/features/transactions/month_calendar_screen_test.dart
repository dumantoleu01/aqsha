import 'package:aqsha/core/calendar/calendar_month.dart';
import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/features/payments/data/payments_repository_impl.dart';
import 'package:aqsha/features/payments/domain/payment_schedule.dart';
import 'package:aqsha/features/payments/domain/payments_repository.dart';
import 'package:aqsha/features/payments/domain/recurring_payment.dart';
import 'package:aqsha/features/payments/presentation/cubit/day_payments_cubit.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/transactions_repository.dart';
import 'package:aqsha/features/transactions/presentation/cubit/day_entries_cubit.dart';
import 'package:aqsha/features/transactions/presentation/cubit/month_calendar_cubit.dart';
import 'package:aqsha/features/transactions/presentation/cubit/month_picker_cubit.dart';
import 'package:aqsha/features/transactions/presentation/month_calendar_screen.dart';
import 'package:aqsha/features/transactions/presentation/widgets/month_calendar_grid.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

/// «Сегодня» — четверг, 17 декабря 2026, как в макете.
final DateTime _now = DateTime(2026, 12, 17, 14, 32);

void main() {
  setUp(() async {
    await getIt.reset();
    final AppDatabase db = AppDatabase.forTesting(NativeDatabase.memory());
    getIt
      ..registerSingleton<AppDatabase>(db)
      ..registerLazySingleton<TransactionsRepository>(
        () => TransactionsRepositoryImpl(getIt()),
      )
      ..registerLazySingleton<PaymentsRepository>(
        () => PaymentsRepositoryImpl(getIt()),
      )
      ..registerFactory<DayPaymentsCubit>(
        () => DayPaymentsCubit(getIt(), clock: () => _now),
      )
      ..registerFactory<MonthCalendarCubit>(
        () => MonthCalendarCubit(getIt(), getIt(), clock: () => _now),
      )
      ..registerFactory<MonthPickerCubit>(
        () => MonthPickerCubit(getIt(), clock: () => _now),
      )
      ..registerFactory<DayEntriesCubit>(() => DayEntriesCubit(getIt()));
    final int gold = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card),
        );
    Future<void> add(DateTime date, int tenge, EntryType type, String note) =>
        getIt<TransactionsRepository>().createTransaction(
          accountId: gold,
          amountMinor: tenge * 100,
          type: type,
          date: date,
          note: note,
        );
    await add(
      DateTime(2026, 12, 17, 9),
      6640,
      EntryType.expense,
      'такси до работы',
    );
    await add(DateTime(2026, 12, 16, 18), 450000, EntryType.income, 'зарплата');
    await add(DateTime(2026, 12, 16, 12), 12990, EntryType.expense, 'SMALL');
    await add(DateTime(2026, 11, 5, 12), 2500, EntryType.expense, 'аптека');
  });

  tearDown(() async {
    await getIt<AppDatabase>().close();
    await getIt.reset();
  });

  Future<void> settle(WidgetTester tester) async {
    for (int i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.pumpAndSettle();
  }

  Future<void> pumpCalendar(WidgetTester tester, AppSkin skin) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final GoRouter router = GoRouter(
      initialLocation: '/calendar',
      routes: <RouteBase>[
        GoRoute(
          path: '/calendar',
          builder: (_, _) =>
              const MonthCalendarScreen(month: CalendarMonth(2026, 12)),
        ),
        GoRoute(
          path: '/transactions/:id',
          builder: (_, GoRouterState s) =>
              Text('правка ${s.pathParameters['id']}'),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.of(skin, Brightness.light),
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

  Finder money(String pattern) =>
      find.textContaining(RegExp('^${pattern.replaceAll(' ', r'\s')}\$'));

  /// «Расходы 19 630 ₸» — подпись и сумма одной строкой.
  Finder total(String label, String amount) =>
      find.textContaining(RegExp('$label\\s${amount.replaceAll(' ', r'\s')}'));

  Finder inDay(int day, String text) => find.descendant(
    of: find.byKey(MonthCalendarGrid.dayKey(day)),
    matching: find.text(text),
  );

  for (final AppSkin skin in AppSkin.values) {
    testWidgets('${skin.name}: неделя с пн, в дне — расход и доход кратко', (
      WidgetTester tester,
    ) async {
      await pumpCalendar(tester, skin);

      expect(find.text('Пн'), findsOneWidget);
      expect(find.textContaining('Декабрь'), findsOneWidget);
      expect(total('Расходы', '19 630 ₸'), findsOneWidget);
      expect(total('Доходы', '450 000 ₸'), findsOneWidget);
      expect(inDay(16, '+450к'), findsOneWidget);
      expect(inDay(16, '13к'), findsOneWidget);
      expect(inDay(17, '6,6к'), findsOneWidget);
      expect(inDay(18, '18'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await unmount(tester);
    });
  }

  testWidgets('тап по дню — шторка с записями дня; тап по записи — правка', (
    WidgetTester tester,
  ) async {
    await pumpCalendar(tester, AppSkin.tun);

    await tester.tap(find.byKey(MonthCalendarGrid.dayKey(17)));
    await settle(tester);
    expect(find.text('Записи за 17 дек.'), findsOneWidget);
    expect(find.text('такси до работы'), findsOneWidget);
    expect(money('− 6 640 ₸'), findsNWidgets(2)); // итог дня и запись

    await tester.tap(find.text('такси до работы'));
    await settle(tester);
    expect(find.text('правка 1'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('день платежа — точка; в шторке платёж с «Оплатить»', (
    WidgetTester tester,
  ) async {
    await tester.runAsync(
      () => getIt<PaymentsRepository>().createPayment(
        RecurringPayment(
          id: 0,
          name: 'Kaspi рассрочка',
          kind: PaymentKind.installment,
          amountMinor: 4165000,
          accountId: 1,
          schedule: const PaymentSchedule.monthly(20),
          startDate: DateTime(2026, 12, 1),
          totalCount: 12,
          paidBeforeCount: 6,
        ),
      ),
    );
    await pumpCalendar(tester, AppSkin.tun);
    expect(find.text('платёж по графику'), findsOneWidget);

    // Будущий день с платежом открывается.
    await tester.tap(find.byKey(MonthCalendarGrid.dayKey(20)));
    await settle(tester);
    expect(find.text('Kaspi рассрочка'), findsOneWidget);
    expect(find.textContaining('7-й из 12'), findsOneWidget);

    await tester.tap(find.text('Оплатить'));
    await settle(tester);
    expect(find.text('Оплатить'), findsNothing);
    expect(find.textContaining('оплачено'), findsWidgets);
    final List<TransactionRow> paid =
        await tester.runAsync(
          () => getIt<AppDatabase>()
              .select(getIt<AppDatabase>().transactions)
              .get(),
        ) ??
        <TransactionRow>[];
    expect(
      paid.where((TransactionRow t) => t.note == 'Kaspi рассрочка'),
      hasLength(1),
    );
    await unmount(tester);
  });

  testWidgets('будущий день не открывается; «Сегодня» после листания', (
    WidgetTester tester,
  ) async {
    await pumpCalendar(tester, AppSkin.tun);

    await tester.tap(find.byKey(MonthCalendarGrid.dayKey(25)));
    await settle(tester);
    expect(find.textContaining('Записи за'), findsNothing);

    await tester.fling(
      find.byType(MonthCalendarGrid),
      const Offset(300, 0),
      1000,
    );
    await settle(tester);
    expect(find.textContaining('Ноябрь'), findsOneWidget);
    expect(total('Расходы', '2 500 ₸'), findsOneWidget);

    await tester.tap(find.text('Сегодня'));
    await settle(tester);
    expect(find.textContaining('Декабрь'), findsOneWidget);
    await unmount(tester);
  });
}
