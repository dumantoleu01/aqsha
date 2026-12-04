import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../accounts/domain/account.dart';
import '../../../categories/domain/category.dart';
import '../../domain/payment_input.dart';
import '../../domain/recurring_payment.dart';

part 'payment_form_state.freezed.dart';

@freezed
sealed class PaymentFormState with _$PaymentFormState {
  const factory PaymentFormState.loading() = PaymentFormLoading;

  const factory PaymentFormState.notFound() = PaymentFormNotFound;

  const factory PaymentFormState.ready({
    /// Платёж на правке; `null` — новый.
    RecurringPayment? original,
    required PaymentInput input,
    required List<Account> accounts,
    required List<Category> categories,

    /// Сколько платежей уже отмечено в Aqsha (меньше «уже оплачено» нельзя).
    @Default(0) int markCount,
    PaymentInputError? error,
    @Default(false) bool saving,

    /// Показать пояснение перед системным запросом уведомлений.
    @Default(false) bool askPermission,

    /// Напоминание включено, а уведомления запрещены.
    @Default(false) bool notificationsOff,
  }) = PaymentFormReady;

  /// Сохранено, в архиве или восстановлено — форму можно закрывать.
  const factory PaymentFormState.done() = PaymentFormDone;
}
