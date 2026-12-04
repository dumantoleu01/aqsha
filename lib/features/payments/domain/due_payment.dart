import 'package:freezed_annotation/freezed_annotation.dart';

import 'payment_due.dart';
import 'payment_match.dart';
import 'payment_timeline.dart';
import 'recurring_payment.dart';

part 'due_payment.freezed.dart';

/// Строка списка: платёж, его платёж по дате [due] и, если нашлась,
/// похожая трата («Это она?»).
@freezed
abstract class DuePayment with _$DuePayment {
  const DuePayment._();

  const factory DuePayment({
    required PaymentTimeline timeline,
    required PaymentDue due,
    PaymentMatch? match,
  }) = _DuePayment;

  RecurringPayment get payment => timeline.payment;
}
