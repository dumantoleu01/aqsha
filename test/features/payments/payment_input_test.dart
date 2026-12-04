import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/payments/domain/payment_input.dart';
import 'package:aqsha/features/payments/domain/payment_schedule.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final PaymentInput iphone = PaymentInput(
    kind: PaymentKind.installment,
    accountId: 1,
    schedule: const PaymentSchedule.monthly(20),
    startDate: DateTime(2026, 11, 1),
    totalCount: 12,
    paidCount: 6,
  );

  test('осталось платежей — всего минус оплачено; у подписки — нет', () {
    expect(iphone.remainingCount, 6);
    expect(iphone.withKind(PaymentKind.subscription).remainingCount, isNull);
  });

  test('последний платёж учитывает отмеченные в Aqsha', () {
    // 5 до учёта + 1 отмечен (ноябрь): платежи с ноября, всего 7 → май.
    expect(iphone.lastDate(markCount: 1), DateTime(2027, 5, 20));
    expect(iphone.lastDate(markCount: 0), DateTime(2027, 4, 20));
    expect(iphone.withKind(PaymentKind.other).lastDate(markCount: 0), isNull);
  });

  test('ближайший платёж — не раньше сегодня и даты начала', () {
    expect(iphone.nextDate(DateTime(2026, 12, 12, 9)), DateTime(2026, 12, 20));
    expect(
      iphone
          .copyWith(startDate: DateTime(2027, 2, 1))
          .nextDate(DateTime(2026, 12, 12)),
      DateTime(2027, 2, 20),
    );
  });
}
