import 'package:aqsha/core/calendar/calendar_month.dart';
import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/payments/data/payments_repository_impl.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/ledger_day.dart';
import 'package:aqsha/features/transactions/domain/month_calendar.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:aqsha/features/transactions/presentation/cubit/day_entries_cubit.dart';
import 'package:aqsha/features/transactions/presentation/cubit/day_entries_state.dart';
import 'package:aqsha/features/transactions/presentation/cubit/month_calendar_cubit.dart';
import 'package:aqsha/features/transactions/presentation/cubit/month_calendar_state.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late TransactionsRepositoryImpl tx;
  late int gold;

  Future<int> spend(DateTime date, int tenge) => tx.createTransaction(
    accountId: gold,
    amountMinor: tenge * 100,
    type: EntryType.expense,
    date: date,
  );

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    tx = TransactionsRepositoryImpl(db);
    gold = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card),
        );
    await spend(DateTime(2026, 12, 17, 9), 6640);
    await spend(DateTime(2026, 12, 16, 9), 12990);
    await spend(DateTime(2026, 11, 20, 9), 500);
  });
  tearDown(() => db.close());

  group('календарь месяца', () {
    MonthCalendarCubit cubit() => MonthCalendarCubit(
      tx,
      PaymentsRepositoryImpl(db),
      clock: () => DateTime(2026, 12, 17, 14),
    );

    Matcher calendar(CalendarMonth m, int expenseMinor) =>
        isA<MonthCalendarLoaded>().having(
          (MonthCalendarLoaded s) =>
              (s.calendar.month, s.calendar.totals.expenseMinor),
          'месяц и расходы',
          (m, expenseMinor),
        );

    test('месяц с расходами по дням и «сегодня»', () async {
      final MonthCalendarCubit c = cubit();
      final Future<void> states = expectLater(
        c.stream,
        emitsInOrder(<Matcher>[
          isA<MonthCalendarLoading>(),
          calendar(const CalendarMonth(2026, 12), 1963000),
        ]),
      );
      c.open(const CalendarMonth(2026, 12));
      await states;
      final MonthCalendar cal = (c.state as MonthCalendarLoaded).calendar;
      expect(cal.days[16].isToday, isTrue);
      expect(cal.days[15].expenseMinor, 1299000);
      await c.close();
    });

    test('соседний месяц; будущий — недоступен', () async {
      final MonthCalendarCubit c = cubit();
      c.open(const CalendarMonth(2026, 12));
      await c.stream.firstWhere((Object s) => s is MonthCalendarLoaded);
      final Future<void> states = expectLater(
        c.stream,
        emitsInOrder(<Matcher>[
          isA<MonthCalendarLoading>(),
          calendar(const CalendarMonth(2026, 11), 50000),
        ]),
      );
      c
        ..showMonth(const CalendarMonth(2027, 1))
        ..showMonth(const CalendarMonth(2026, 11));
      await states;
      expect(c.currentMonth, const CalendarMonth(2026, 12));
      await c.close();
    });

    test('по счёту: расходы только этого счёта', () async {
      final int cash = await db
          .into(db.accounts)
          .insert(
            AccountsCompanion.insert(name: 'Наличные', type: AccountType.cash),
          );
      await tx.createTransaction(
        accountId: cash,
        amountMinor: 100000,
        type: EntryType.expense,
        date: DateTime(2026, 12, 17, 10),
      );
      final MonthCalendarCubit c = cubit();
      final Future<void> states = expectLater(
        c.stream,
        emitsThrough(calendar(const CalendarMonth(2026, 12), 1963000)),
      );
      c.open(const CalendarMonth(2026, 12), accountIds: <int>{gold});
      await states;
      final Future<void> november = expectLater(
        c.stream,
        emitsThrough(calendar(const CalendarMonth(2026, 11), 50000)),
      );
      c.showMonth(const CalendarMonth(2026, 11));
      await november;
      await c.close();
    });
  });

  test('записи дня по счёту — только его', () async {
    final int cash = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Наличные', type: AccountType.cash),
        );
    final int taxi = await tx.createTransaction(
      accountId: cash,
      amountMinor: 100000,
      type: EntryType.expense,
      date: DateTime(2026, 12, 17, 10),
    );
    final DayEntriesCubit c = DayEntriesCubit(tx);
    c.open(DateTime(2026, 12, 17), accountIds: <int>{cash});
    final DayEntriesState s = await c.stream.first;
    expect(
      (s as DayEntriesLoaded).day.items.map((TransactionListItem i) => i.id),
      <int>[taxi],
    );
    await c.close();
  });

  test('записи дня: только этот день и обновляются вживую', () async {
    final DayEntriesCubit c = DayEntriesCubit(tx);
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        isA<DayEntriesLoaded>().having(
          (DayEntriesLoaded s) => s.day.items.length,
          'записей',
          1,
        ),
        isA<DayEntriesLoaded>()
            .having(
              (DayEntriesLoaded s) => s.day.date,
              'день',
              DateTime(2026, 12, 17),
            )
            .having(
              (DayEntriesLoaded s) => s.day.expenseMinor,
              'расход',
              1164000,
            ),
      ]),
    );
    c.open(DateTime(2026, 12, 17, 22));
    await c.stream.first;
    await spend(DateTime(2026, 12, 17, 20), 5000);
    await states;
    expect(
      (c.state as DayEntriesLoaded).day.items.map(
        (TransactionListItem i) => i.amountMinor,
      ),
      <int>[500000, 664000],
    );
    expect((c.state as DayEntriesLoaded).day, isA<LedgerDay>());
    await c.close();
  });
}
