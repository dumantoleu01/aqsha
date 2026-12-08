import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/capture/domain/payment_origin.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  PaymentOrigin of(
    TransactionSource source, {
    String? merchant,
    String? note,
    String? accountName,
  }) => PaymentOrigin.of(
    source: source,
    merchant: merchant,
    note: note,
    accountName: accountName,
  );

  test('walletPay → Apple Pay', () {
    expect(of(TransactionSource.walletPay), PaymentOrigin.applePay);
  });

  test('пуш с Kaspi в тексте → пуш Kaspi', () {
    expect(
      of(TransactionSource.autoPush, note: 'Kaspi: покупка 1 250 ₸'),
      PaymentOrigin.kaspiPush,
    );
  });

  test('пуш с Freedom в продавце → пуш Freedom', () {
    expect(
      of(TransactionSource.autoPush, merchant: 'Freedom Bank'),
      PaymentOrigin.freedomPush,
    );
  });

  test('пуш Halyk — по слову в тексте или по имени счёта', () {
    expect(
      of(TransactionSource.autoPush, note: 'Halyk: Оплата 1 490 ₸'),
      PaymentOrigin.halykPush,
    );
    expect(
      of(TransactionSource.autoPush, merchant: 'MAINSHOP', accountName: 'Халық'),
      PaymentOrigin.halykPush,
    );
  });

  test('банк в тексте не найден → по имени счёта', () {
    expect(
      of(
        TransactionSource.autoPush,
        merchant: 'YANDEX GO',
        accountName: 'Каспи Голд',
      ),
      PaymentOrigin.kaspiPush,
    );
  });

  test('банк не определён → просто пуш', () {
    expect(
      of(
        TransactionSource.autoPush,
        merchant: 'Айгерим С.',
        accountName: 'Наличные',
      ),
      PaymentOrigin.push,
    );
  });

  test('ручные и импортированные — без бейджа', () {
    expect(of(TransactionSource.manual), PaymentOrigin.none);
    expect(of(TransactionSource.import), PaymentOrigin.none);
  });
}
