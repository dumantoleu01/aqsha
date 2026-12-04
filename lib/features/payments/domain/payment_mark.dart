import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_mark.freezed.dart';

/// Отметка «оплачено» за период платежа ([period] — как
/// `PaymentSchedule.periodOf`). [transactionId] — операция оплаты:
/// созданная кнопкой «Оплатить» или найденная («Это она?»).
@freezed
abstract class PaymentMark with _$PaymentMark {
  const factory PaymentMark({
    required int id,
    required int paymentId,
    required String period,
    int? transactionId,
    required DateTime paidAt,
  }) = _PaymentMark;
}
