import 'package:aqsha/features/accounts/presentation/widgets/account_form_body.dart';
import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart';
import 'package:aqsha/features/accounts/domain/account.dart';
import 'package:aqsha/features/accounts/domain/accounts_repository.dart';
import 'package:aqsha/features/accounts/presentation/account_form_screen.dart';
import 'package:aqsha/features/accounts/presentation/accounts_screen.dart';
import 'package:aqsha/features/accounts/presentation/cubit/account_form_cubit.dart';
import 'package:aqsha/features/accounts/presentation/cubit/accounts_cubit.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  late AppDatabase db;
  late AccountsRepository repo;
  late int gold;
  late int old;

  setUp(() async {
    await getIt.reset();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = AccountsRepositoryImpl(db);
    getIt
      ..registerFactory<AccountsCubit>(() => AccountsCubit(repo))
      ..registerFactory<AccountFormCubit>(() => AccountFormCubit(repo));
    gold = await repo.createAccount(
      name: 'Kaspi Gold',
      type: AccountType.card,
      currency: 'KZT',
      initialBalanceMinor: 1000000,
    );
    old = await repo.createAccount(
      name: 'Старая карта',
      type: AccountType.card,
      currency: 'KZT',
      initialBalanceMinor: 0,
    );
    await repo.archiveAccount(old);
  });

  tearDown(() async {
    await db.close();
    await getIt.reset();
  });

  Future<void> settle(WidgetTester tester) async {
    for (int i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.pumpAndSettle();
  }

  Future<void> open(WidgetTester tester, String location) async {
    final GoRouter router = GoRouter(
      initialLocation: '/settings/accounts',
      routes: <RouteBase>[
        GoRoute(
          path: '/settings/accounts',
          builder: (_, _) => const AccountsScreen(),
          routes: <RouteBase>[
            GoRoute(
              path: ':id',
              builder: (_, GoRouterState s) => AccountFormScreen(
                accountId: int.parse(s.pathParameters['id']!),
              ),
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.of(AppSkin.tun, Brightness.light),
        locale: const Locale('ru'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        routerConfig: router,
      ),
    );
    if (location != '/settings/accounts') router.push(location);
    await settle(tester);
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('архивные — секцией внизу; «Восстановить» возвращает счёт', (
    WidgetTester tester,
  ) async {
    await open(tester, '/settings/accounts');

    expect(find.text('АРХИВ'), findsOneWidget);
    expect(find.text('Старая карта'), findsOneWidget);
    await tester.tap(find.byTooltip('Восстановить'));
    await settle(tester);

    expect(find.text('АРХИВ'), findsNothing);
    final List<Account> active = (await tester.runAsync(
      () => repo.watchAccounts().first,
    ))!;
    expect(active.map((Account a) => a.id), <int>[gold, old]);
    await unmount(tester);
  });

  testWidgets('тап по счёту — правка: имя предзаполнено, сохраняется', (
    WidgetTester tester,
  ) async {
    await open(tester, '/settings/accounts');

    await tester.tap(find.text('Kaspi Gold'));
    await settle(tester);
    expect(find.widgetWithText(TextField, 'Kaspi Gold'), findsOneWidget);
    expect(find.text('В архив'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextField, 'Kaspi Gold'),
      'Kaspi Red',
    );
    await tester.tap(find.text('Сохранить'));
    await settle(tester);

    expect(find.text('Kaspi Red'), findsOneWidget); // снова в списке
    await unmount(tester);
  });

  testWidgets('последние 4 цифры: только цифры, в списке «Карта · ••0707»', (
    WidgetTester tester,
  ) async {
    await open(tester, '/settings/accounts');
    expect(find.text('Карта'), findsWidgets);

    await tester.tap(find.text('Kaspi Gold'));
    await settle(tester);
    expect(find.text('Последние 4 цифры'), findsOneWidget);
    final Finder digits = find.widgetWithText(TextField, 'карты или счёта');
    await tester.enterText(digits, '07a07-9');
    await tester.pump();
    expect(find.widgetWithText(TextField, '0707'), findsOneWidget);

    await tester.tap(find.text('Сохранить'));
    await settle(tester);
    expect(find.text('Карта · ••0707'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('«В архив» из правки', (WidgetTester tester) async {
    await open(tester, '/settings/accounts/$gold');

    await tester.ensureVisible(find.text('В архив'));
    await tester.tap(find.text('В архив'));
    await settle(tester);

    final Account? a = await tester.runAsync<Account?>(
      () => repo.findAccount(gold),
    );
    expect(a!.isArchived, isTrue);
    await unmount(tester);
  });

  testWidgets('единственный активный счёт удалить нельзя', (
    WidgetTester tester,
  ) async {
    await open(tester, '/settings/accounts/$gold');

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
    await settle(tester);
    expect(
      find.text('Единственный счёт удалить нельзя — сначала добавьте другой.'),
      findsOneWidget,
    );
    await tester.tap(find.text('ОК'));
    await settle(tester);

    expect(
      await tester.runAsync<Account?>(() => repo.findAccount(gold)),
      isNotNull,
    );
    await unmount(tester);
  });

  testWidgets('«Удалить счёт»: окно с числом операций, счёт удалён', (
    WidgetTester tester,
  ) async {
    await tester.runAsync(() async {
      await repo.createAccount(
        name: 'Наличные',
        type: AccountType.cash,
        currency: 'KZT',
        initialBalanceMinor: 0,
      );
      await db
          .into(db.transactions)
          .insert(
            TransactionsCompanion.insert(
              accountId: gold,
              amountMinor: 5000,
              type: EntryType.expense,
              date: DateTime(2026, 12, 9),
            ),
          );
    });
    await open(tester, '/settings/accounts/$gold');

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
    await settle(tester);
    expect(find.text('Удалить счёт «Kaspi Gold»?'), findsOneWidget);
    expect(find.textContaining('Удалятся его операции: 1.'), findsOneWidget);
    await tester.tap(find.text('Удалить'));
    await settle(tester);

    expect(
      await tester.runAsync<Account?>(() => repo.findAccount(gold)),
      isNull,
    );
    expect(find.text('Наличные'), findsWidgets);
    expect(find.text('Kaspi Gold'), findsNothing);
    await unmount(tester);
  });

  testWidgets('архивный счёт в правке — «Восстановить»', (
    WidgetTester tester,
  ) async {
    await open(tester, '/settings/accounts/$old');

    expect(find.text('В архив'), findsNothing);
    await tester.ensureVisible(find.text('Восстановить'));
    await tester.tap(find.text('Восстановить'));
    await settle(tester);

    final Account? a = await tester.runAsync<Account?>(
      () => repo.findAccount(old),
    );
    expect(a!.isArchived, isFalse);
    await unmount(tester);
  });
}
