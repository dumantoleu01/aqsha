import 'package:freezed_annotation/freezed_annotation.dart';

import 'payment_mark.dart';

part 'payment_due.freezed.dart';

/// Один платёж по графику: дата, период и отметка, если оплачен.
@freezed
abstract class PaymentDue with _$PaymentDue {
  const PaymentDue._();

  const factory PaymentDue({
    required int paymentId,

    /// Дата платежа (полночь).
    required DateTime date,

    /// Ключ периода — для отметки.
    required String period,

    /// Номер платежа рассрочки (с 1) или `null` у бессрочного.
    int? number,
    PaymentMark? mark,
  }) = _PaymentDue;

  bool get isPaid => mark != null;
}
