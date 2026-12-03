import 'package:aqsha/core/enums.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('TransactionSource хранится индексом: старые значения на месте, '
      'walletPay — в конце', () {
    expect(TransactionSource.manual.index, 0);
    expect(TransactionSource.autoPush.index, 1);
    expect(TransactionSource.import.index, 2);
    expect(TransactionSource.walletPay.index, 3);
  });
}
