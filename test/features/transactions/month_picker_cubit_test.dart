import 'package:aqsha/core/calendar/calendar_month.dart';
import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/presentation/cubit/month_picker_cubit.dart';
import 'package:aqsha/features/transactions/presentation/cubit/month_picker_state.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late TransactionsRepositoryImpl tx;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    tx = TransactionsRepositoryImpl(db);
    final int gold = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card),
        );
    Future<void> spend(DateTime date, int tenge) => tx.createTransaction(
      accountId: gold,
      amountMinor: tenge * 100,
      type: EntryType.expense,
      date: date,
    );
    await spend(DateTime(2026, 12, 3), 186400);
    await spend(DateTime(2026, 1, 15), 298400);
    await spend(DateTime(2025, 11, 2), 1000);
  });
  tearDown(() => db.close());

  MonthPickerCubit cubit() =>
      MonthPickerCubit(tx, clock: () => DateTime(2026, 12, 17, 14));

  Matcher year(int y, Map<int, int>? expenses) => isA<MonthPickerState>()
      .having((MonthPickerState s) => s.year, 'год', y)
      .having((MonthPickerState s) => s.expenses, 'расходы', expenses);

  test(
    'открывается на годе выбранного месяца, с расходами по месяцам',
    () async {
      final MonthPickerCubit c = cubit();
      final Future<void> states = expectLater(
        c.stream,
        emitsInOrder(<Matcher>[
          year(2026, null),
          year(2026, <int, int>{1: 29840000, 12: 18640000}),
        ]),
      );
      await c.open(const CalendarMonth(2026, 10));
      await states;
      expect(c.state.selected, const CalendarMonth(2026, 10));
      expect(c.state.current, const CalendarMonth(2026, 12));
      await c.close();
    },
  );

  test('листает годы назад; вперёд дальше текущего — нельзя', () async {
    final MonthPickerCubit c = cubit();
    await c.open(const CalendarMonth(2026, 12));
    expect(c.state.canGoNextYear, isFalse);
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        year(2025, null),
        year(2025, <int, int>{11: 100000}),
        year(2026, null),
      ]),
    );
    await c.nextYear(); // уже текущий год — ничего
    await c.previousYear();
    expect(c.state.canGoNextYear, isTrue);
    expect(c.state.isFuture(const CalendarMonth(2025, 12)), isFalse);
    await c.nextYear();
    await states;
    expect(c.state.isFuture(const CalendarMonth(2027, 1)), isTrue);
    await c.close();
  });
}
