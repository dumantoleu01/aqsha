import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums.dart';
import '../../../core/money/money.dart';
import 'payment_schedule.dart';

part 'recurring_payment.freezed.dart';

/// Обязательный платёж: рассрочка, кредит, подписка, коммуналка. Платежи
/// идут по [schedule] с [startDate]; у рассрочки и кредита — [totalCount]
/// платежей, из них [paidBeforeCount] оплачены до начала учёта в Aqsha.
@freezed
abstract class RecurringPayment with _$RecurringPayment {
  const RecurringPayment._();

  const factory RecurringPayment({
    required int id,
    required String name,
    required PaymentKind kind,

    /// Сумма одного платежа в тиынах.
    required int amountMinor,

    /// Счёт, с которого платим (операция «Оплатить» — с него).
    required int accountId,
    int? categoryId,
    required PaymentSchedule schedule,

    /// С какого дня считаются платежи (полночь).
    required DateTime startDate,

    /// Всего платежей (рассрочка, кредит); `null` — без конца.
    int? totalCount,

    /// Сколько оплачено до начала учёта.
    @Default(0) int paidBeforeCount,
    @Default(PaymentReminder.off) PaymentReminder reminder,
    @Default(false) bool isArchived,
  }) = _RecurringPayment;

  Money get amount => Money(amountMinor);
}
