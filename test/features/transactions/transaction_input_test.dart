import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/transactions/domain/transaction.dart';
import 'package:aqsha/features/transactions/domain/transaction_input.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final DateTime at = DateTime(2026, 12, 4, 14, 30);

  TransactionInput input({
    EntryType type = EntryType.expense,
    int amount = 350000,
    int? account = 1,
    int? to,
  }) => TransactionInput(
    type: type,
    date: at,
    amountMinor: amount,
    accountId: account,
    transferAccountId: to,
    categoryId: 7,
  );

  group('validate', () {
    test('корректный расход и перевод — без ошибок', () {
      expect(input().validate(), isNull);
      expect(input(type: EntryType.transfer, to: 2).validate(), isNull);
    });

    test('сумма должна быть больше нуля', () {
      expect(input(amount: 0).validate(), TransactionInputError.amount);
    });

    test('нужен счёт', () {
      expect(input(account: null).validate(), TransactionInputError.account);
    });

    test('перевод: нужен счёт-получатель, и он другой', () {
      expect(
        input(type: EntryType.transfer).validate(),
        TransactionInputError.transferTarget,
      );
      expect(
        input(type: EntryType.transfer, to: 1).validate(),
        TransactionInputError.sameAccounts,
      );
    });
  });

  test('applyTo: перевод без категории, расход без счёта-получателя', () {
    final Transaction base = Transaction(
      id: 5,
      accountId: 1,
      amountMinor: 100,
      type: EntryType.expense,
      date: DateTime(2026, 12, 1),
      merchant: 'MAGNUM',
      source: TransactionSource.walletPay,
      importHash: 'cap:A',
    );

    final Transaction transfer = input(
      type: EntryType.transfer,
      to: 2,
    ).applyTo(base);
    expect(
      (transfer.type, transfer.categoryId, transfer.transferAccountId),
      (EntryType.transfer, null, 2),
    );
    expect(
      (transfer.id, transfer.merchant, transfer.importHash, transfer.date),
      (5, 'MAGNUM', 'cap:A', at),
    );

    final Transaction expense = input(to: 2).applyTo(base);
    expect((expense.categoryId, expense.transferAccountId), (7, null));
  });

  test('withDay: прошлая дата сохраняет время суток', () {
    expect(
      input().withDay(DateTime(2026, 11, 28)).date,
      DateTime(2026, 11, 28, 14, 30),
    );
  });

  test('of: поля операции для правки', () {
    final TransactionInput i = TransactionInput.of(
      Transaction(
        id: 5,
        accountId: 1,
        transferAccountId: 2,
        amountMinor: 900,
        type: EntryType.transfer,
        date: at,
        note: 'на мелочи',
      ),
    );
    expect(
      (i.type, i.accountId, i.transferAccountId, i.amountMinor, i.note),
      (EntryType.transfer, 1, 2, 900, 'на мелочи'),
    );
  });

  test('effectOn: как операция меняет баланс счёта', () {
    expect(input().effectOn(1), -350000);
    expect(input(type: EntryType.income).effectOn(1), 350000);
    expect(input().effectOn(2), 0);
    final TransactionInput transfer = input(type: EntryType.transfer, to: 2);
    expect((transfer.effectOn(1), transfer.effectOn(2)), (-350000, 350000));
  });
}
