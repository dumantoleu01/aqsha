import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/features/payments/domain/due_payment.dart';
import 'package:aqsha/features/payments/domain/payment_mark.dart';
import 'package:aqsha/features/payments/domain/payments_overview.dart';
import 'package:aqsha/features/payments/presentation/cubit/payments_cubit.dart';
import 'package:aqsha/features/payments/presentation/cubit/payments_state.dart';
import 'package:flutter_test/flutter_test.dart';

import 'payments_test_env.dart';

void main() {
  late PaymentsTestEnv env;

  setUp(() async => env = await PaymentsTestEnv.create());
  tearDown(() => env.db.close());

  PaymentsCubit cubit() => PaymentsCubit(
    env.payments,
    env.transactions,
    env.categories,
    clock: PaymentsTestEnv.clock,
  );

  Future<PaymentsOverview> next(
    PaymentsCubit c,
    bool Function(PaymentsOverview) test,
  ) async {
    final PaymentsLoaded s =
        await c.stream.firstWhere(
              (PaymentsState s) => s is PaymentsLoaded && test(s.overview),
            )
            as PaymentsLoaded;
    return s.overview;
  }

  test('список: «Скоро» с «Это она?» и итог месяца', () async {
    await env.monthly('Интернет', 9, 7990);
    await env.monthly('Коммуналка', 15, 28700);
    await env.spend(DateTime(2026, 12, 9, 12), 7990, merchant: 'BEELINE');
    final PaymentsCubit c = cubit();
    final PaymentsOverview o = await next(
      c,
      (PaymentsOverview o) => o.soon.length == 2,
    );
    expect(o.soon.first.match?.transaction.merchant, 'BEELINE');
    expect(o.monthLeftMinor, 3669000);
    expect(
      (c.state as PaymentsLoaded).categories[env.connection]?.nameRu,
      'Связь',
    );
    await c.close();
  });

  test(
    '«Оплатить» создаёт операцию и переносит в «Оплачено»; «Отменить» — всё назад',
    () async {
      await env.monthly('Коммуналка', 15, 28700);
      final PaymentsCubit c = cubit();
      final DuePayment item = (await next(
        c,
        (PaymentsOverview o) => o.soon.isNotEmpty,
      )).soon.single;

      final Future<PaymentsOverview> paid = next(
        c,
        (PaymentsOverview o) => o.paidThisMonth.isNotEmpty,
      );
      final PaymentMark mark = await c.pay(item);
      expect((await paid).soon, isEmpty);
      final TransactionRow tx = await env.db
          .select(env.db.transactions)
          .getSingle();
      expect(
        (tx.amountMinor, tx.note, tx.date),
        (2870000, 'Коммуналка', PaymentsTestEnv.today),
      );
      expect(mark.transactionId, tx.id);

      final Future<PaymentsOverview> undone = next(
        c,
        (PaymentsOverview o) => o.soon.isNotEmpty,
      );
      await c.undo(mark, deleteTransaction: true);
      await undone;
      expect(await env.db.select(env.db.transactions).get(), isEmpty);
      await c.close();
    },
  );

  test('«Это она» отмечает найденной тратой, без новой операции', () async {
    await env.monthly('Интернет', 9, 7990);
    final int txId = await env.spend(DateTime(2026, 12, 9, 12), 7990);
    final PaymentsCubit c = cubit();
    final DuePayment item = (await next(
      c,
      (PaymentsOverview o) => o.soon.isNotEmpty && o.soon.first.match != null,
    )).soon.single;
    final PaymentMark? mark = await c.confirmMatch(item);
    expect(mark?.transactionId, txId);
    expect(await env.db.select(env.db.transactions).get(), hasLength(1));
    await c.close();
  });
}
