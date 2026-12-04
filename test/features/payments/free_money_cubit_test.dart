import 'package:aqsha/features/payments/data/payday_settings_repository_impl.dart';
import 'package:aqsha/features/payments/domain/due_payment.dart';
import 'package:aqsha/features/payments/presentation/cubit/free_money_cubit.dart';
import 'package:aqsha/features/payments/presentation/cubit/free_money_state.dart';
import 'package:aqsha/features/payments/presentation/cubit/payday_cubit.dart';
import 'package:aqsha/features/payments/presentation/cubit/payday_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'payments_test_env.dart';

void main() {
  late PaymentsTestEnv env;
  late PaydaySettingsRepositoryImpl payday;

  setUp(() async {
    env = await PaymentsTestEnv.create();
    SharedPreferences.setMockInitialValues(<String, Object>{});
    payday = PaydaySettingsRepositoryImpl(
      await SharedPreferences.getInstance(),
    );
    for (final int month in <int>[9, 10, 11]) {
      await env.income(DateTime(2026, month, 25, 9), 450000);
    }
    await env.monthly('Интернет', 9, 7990);
    await env.monthly('Коммуналка', 15, 28700);
    await env.monthly('Kaspi рассрочка', 20, 41650, total: 12, paidBefore: 6);
    await env.monthly('iCloud+', 28, 1490);
  });
  tearDown(() => env.db.close());

  FreeMoneyCubit cubit() => FreeMoneyCubit(
    env.accounts,
    env.payments,
    env.transactions,
    env.categories,
    payday,
    clock: PaymentsTestEnv.clock,
  );

  /// Карта и наличные (без депозита) + три зарплаты.
  const int balance = 14194000 + 3 * 45000000;

  test(
    'угаданная зарплата 25-го: на счетах − платежи до неё, ближайшие 3',
    () async {
      final FreeMoneyCubit c = cubit();
      final FreeMoneyLoaded s =
          await c.stream.firstWhere((FreeMoneyState s) => s is FreeMoneyLoaded)
              as FreeMoneyLoaded;
      expect(s.free.payday, DateTime(2026, 12, 25));
      expect(s.paydayGuessed, isTrue);
      expect(s.free.balanceMinor, balance);
      expect(s.free.obligationsMinor, 7834000);
      expect(s.free.daysLeft, 13);
      expect(s.upcoming.map((DuePayment d) => d.payment.name), <String>[
        'Интернет',
        'Коммуналка',
        'Kaspi рассрочка',
      ]);
      await c.close();
    },
  );

  test('свой день зарплаты важнее угаданного', () async {
    await payday.setManualDay(15);
    final FreeMoneyCubit c = cubit();
    final FreeMoneyLoaded s =
        await c.stream.firstWhere((FreeMoneyState s) => s is FreeMoneyLoaded)
            as FreeMoneyLoaded;
    expect(s.free.payday, DateTime(2026, 12, 15));
    expect(s.paydayGuessed, isFalse);
    expect(s.free.obligationsMinor, 799000);
    await c.close();
  });

  test('настройка «День зарплаты»: угадано, свой, снова угадывать', () async {
    final PaydayCubit c = PaydayCubit(
      payday,
      env.transactions,
      clock: PaymentsTestEnv.clock,
    );
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<PaydayState>[
        const PaydayState.loaded(day: 25, guessed: true),
        const PaydayState.loaded(day: 10, guessed: false),
        const PaydayState.loaded(day: 25, guessed: true),
      ]),
    );
    await c.stream.first;
    await c.setDay(10);
    await c.setDay(null);
    await states;
    await c.close();
  });
}
