import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/core/ui/ornament_divider.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:aqsha/features/transactions/domain/transactions_repository.dart';
import 'package:aqsha/features/transactions/presentation/cubit/transactions_cubit.dart';
import 'package:aqsha/features/transactions/presentation/transactions_screen.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() async {
    await getIt.reset();
    final AppDatabase db = AppDatabase.forTesting(NativeDatabase.memory());
    getIt
      ..registerSingleton<AppDatabase>(db)
      ..registerLazySingleton<TransactionsRepository>(
        () => TransactionsRepositoryImpl(getIt()),
      )
      ..registerFactory<TransactionsCubit>(() => TransactionsCubit(getIt()));
    final int account = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(name: 'Kaspi', type: AccountType.card),
        );
    final DateTime now = DateTime.now();
    Future<void> add(int day, int hour, int tenge, String m, EntryType t) =>
        getIt<TransactionsRepository>().createTransaction(
          accountId: account,
          amountMinor: tenge * 100,
          type: t,
          date: DateTime(now.year, now.month, now.day - day, hour),
          merchant: m,
        );
    await add(0, 2, 3500, 'MAGNUM', EntryType.expense);
    await add(0, 1, 1250, 'Coffee Boom', EntryType.expense);
    await add(1, 12, 450000, 'Зарплата', EntryType.income);
    await add(1, 9, 7990, 'SMALL', EntryType.expense);
  });

  tearDown(() async {
    await getIt<AppDatabase>().close();
    await getIt.reset();
  });

  Future<void> pumpScreen(WidgetTester tester, AppSkin skin) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.of(skin, Brightness.light),
        locale: const Locale('ru'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const TransactionsScreen(),
      ),
    );
    for (int i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.pumpAndSettle();
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  }

  Finder money(String pattern) =>
      find.textContaining(RegExp('^${pattern.replaceAll(' ', r'\s')}\$'));

  Finder inCard(String title) =>
      find.ancestor(of: find.text(title), matching: find.byType(Card));

  testWidgets('Түн: итог дня в заголовке, строки дня — в карточке', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, AppSkin.tun);

    expect(find.text('Сегодня'), findsOneWidget);
    expect(money('− 4 750 ₸'), findsOneWidget);
    expect(find.text('Вчера'), findsOneWidget);
    expect(money(r'\+ 442 010 ₸'), findsOneWidget);
    expect(inCard('MAGNUM'), findsOneWidget);
    expect(
      tester.widget<Card>(inCard('MAGNUM')),
      same(tester.widget<Card>(inCard('Coffee Boom'))),
    );
    expect(find.byType(OrnamentDivider), findsNothing);
    await unmount(tester);
  });

  testWidgets('Дала: заголовки дней антиквой и орнамент под заголовком', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, AppSkin.dala);

    expect(
      tester.widget<Text>(find.text('Сегодня')).style?.fontFamily,
      'Georgia',
    );
    expect(find.byType(OrnamentDivider), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('Классика: как раньше — без итога дня и без карточек', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, AppSkin.classic);

    expect(find.text('Сегодня'), findsOneWidget);
    expect(money('− 4 750 ₸'), findsNothing);
    expect(inCard('MAGNUM'), findsNothing);
    expect(find.byType(OrnamentDivider), findsNothing);
    await unmount(tester);
  });
}
