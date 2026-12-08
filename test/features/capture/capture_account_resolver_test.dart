import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/capture/domain/captured_payment.dart';
import 'package:flutter_test/flutter_test.dart';

import 'capture_test_env.dart';

void main() {
  late CaptureTestEnv env;
  final DateTime at = DateTime(2026, 12, 3);

  setUp(() => env = CaptureTestEnv());
  tearDown(() => env.dispose());

  CapturedPayment from({String? card, String? app}) => CapturedPayment(
    id: 'x',
    kind: card != null ? CaptureKind.wallet : CaptureKind.notification,
    createdAt: at,
    card: card,
    app: app,
  );

  test('нет счетов → null', () async {
    expect(await env.accountResolver.resolve(from(card: 'Kaspi Gold')), isNull);
  });

  test('сохранённая привязка источника важнее эвристики', () async {
    await env.account('Kaspi', AccountType.card);
    final int cash = await env.account('Наличные', AccountType.cash);
    await env.sources.save(sourceKey: 'kaspi gold', accountId: cash);
    expect(await env.accountResolver.resolve(from(card: 'Kaspi Gold')), cash);
  });

  test('эвристика по банку (в т.ч. кириллица) и сохранение привязки', () async {
    await env.account('Карта', AccountType.card);
    final int freedom = await env.account('Фридом Банк', AccountType.card);
    expect(
      await env.accountResolver.resolve(from(app: 'kz.freedombank.mobile')),
      freedom,
    );
    expect(await env.sources.findAccountId('kz freedombank mobile'), freedom);
  });

  test('пакет Halyk на Android — kz.kkb.homebank, без слова halyk', () async {
    await env.account('Карта', AccountType.card);
    final int halyk = await env.account('Халық', AccountType.card);
    expect(
      await env.accountResolver.resolve(from(app: 'kz.kkb.homebank')),
      halyk,
    );
  });

  test('банк не найден → первый счёт-карта, затем первый счёт', () async {
    final int cash = await env.account('Наличные', AccountType.cash);
    expect(await env.accountResolver.resolve(from(card: 'Visa')), cash);

    final int card = await env.account('Карта', AccountType.card);
    expect(await env.accountResolver.resolve(from(card: 'Mastercard')), card);
  });

  test('привязка к архивному счёту игнорируется', () async {
    final int kaspi = await env.account('Kaspi', AccountType.card);
    final int old = await env.account('Старая', AccountType.card);
    await env.sources.save(sourceKey: 'kaspi gold', accountId: old);
    await env.db.customStatement(
      'UPDATE accounts SET is_archived = 1 WHERE id = ?',
      <Object>[old],
    );
    expect(await env.accountResolver.resolve(from(card: 'Kaspi Gold')), kaspi);
  });
}
