import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/money/money.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/skin_tokens.dart';
import 'package:aqsha/features/budgets/data/budgets_repository_impl.dart';
import 'package:aqsha/features/dashboard/data/analytics_repository_impl.dart';
import 'package:aqsha/features/home_widget/data/home_widget_sync.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'fake_home_widget_gateway.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase db;
  late FakeHomeWidgetGateway gateway;
  late HomeWidgetSync sync;
  late int account;
  final DateTime now = DateTime.now();

  setUpAll(() => initializeDateFormatting('ru'));

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    account = await db
        .into(db.accounts)
        .insert(
          AccountsCompanion.insert(
            name: 'Kaspi Gold',
            type: AccountType.card,
            initialBalanceMinor: const Value<int>(0),
          ),
        );
    gateway = FakeHomeWidgetGateway();
    sync = HomeWidgetSync(
      AnalyticsRepositoryImpl(db),
      BudgetsRepositoryImpl(db),
      gateway,
      debounce: const Duration(milliseconds: 20),
    );
  });

  tearDown(() async {
    await sync.stop();
    await db.close();
  });

  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 150));

  Future<void> spend(int tenge) =>
      TransactionsRepositoryImpl(db).createTransaction(
        accountId: account,
        amountMinor: tenge * 100,
        type: EntryType.expense,
        date: now,
      );

  String todayValue() =>
      (gateway.last['today']! as Map<String, Object?>)['value']! as String;

  test('пока язык неизвестен — не пишет; потом один снимок', () async {
    sync.start();
    await settle();
    expect(gateway.published, isEmpty);

    sync
      ..updateLanguage('ru')
      ..updateTheme('dark')
      ..updateSkin(AppSkin.dala);
    await settle();
    expect(gateway.published, hasLength(1));
    expect(gateway.last['theme'], 'dark');
    expect(todayValue(), Money.zero.format());
  });

  test('новые траты и смена стиля — снимок обновляется (с паузой)', () async {
    sync
      ..start()
      ..updateLanguage('ru');
    await settle();
    final int before = gateway.published.length;

    await spend(2500);
    await spend(1000);
    await settle();
    expect(todayValue(), Money.fromMajor(3500).format());
    expect(gateway.published.length, before + 1);

    sync.updateSkin(AppSkin.pop);
    await settle();
    final Map<String, Object?> colors =
        gateway.last['colors']! as Map<String, Object?>;
    expect(
      (colors['light']! as Map<String, Object?>)['accent'],
      SkinTokens.of(AppSkin.pop, Brightness.light).accent.toARGB32(),
    );
  });
}
