import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums.dart';
import 'payment_mark.dart';
import 'payment_schedule.dart';
import 'payment_timeline.dart';
import 'recurring_payment.dart';

part 'payment_input.freezed.dart';

/// Почему форму платежа нельзя сохранить.
enum PaymentInputError { name, amount, account }

/// Число платежей рассрочки и кредита по умолчанию.
const int defaultPaymentCount = 12;

/// Введённое в форме платежа (кроме названия и суммы — они в полях).
@freezed
abstract class PaymentInput with _$PaymentInput {
  const PaymentInput._();

  const factory PaymentInput({
    required PaymentKind kind,
    int? accountId,
    int? categoryId,
    required PaymentSchedule schedule,
    required DateTime startDate,

    /// Всего платежей — у рассрочки и кредита.
    int? totalCount,

    /// Оплачено всего: до учёта и отмеченные в Aqsha.
    @Default(0) int paidCount,
    @Default(PaymentReminder.dayBefore) PaymentReminder reminder,
  }) = _PaymentInput;

  /// Новый платёж: рассрочка на 12 платежей каждое сегодняшнее число,
  /// учёт с сегодня, напоминание за день.
  factory PaymentInput.fresh({required DateTime today, int? accountId}) =>
      PaymentInput(
        kind: PaymentKind.installment,
        accountId: accountId,
        schedule: PaymentSchedule.monthly(today.day),
        startDate: DateTime(today.year, today.month, today.day),
        totalCount: defaultPaymentCount,
      );

  /// Поля сохранённого платежа; [markCount] — сколько отмечено в Aqsha.
  factory PaymentInput.of(RecurringPayment p, {required int markCount}) =>
      PaymentInput(
        kind: p.kind,
        accountId: p.accountId,
        categoryId: p.categoryId,
        schedule: p.schedule,
        startDate: p.startDate,
        totalCount: p.totalCount,
        paidCount: p.paidBeforeCount + markCount,
        reminder: p.reminder,
      );

  /// Рассрочка и кредит — с числом платежей.
  bool get counted =>
      kind == PaymentKind.installment || kind == PaymentKind.loan;

  /// Другой вид: у рассрочки и кредита появляется число платежей.
  PaymentInput withKind(PaymentKind next) {
    final PaymentInput i = copyWith(kind: next);
    return i.counted
        ? i.copyWith(totalCount: totalCount ?? defaultPaymentCount)
        : i.copyWith(totalCount: null, paidCount: 0);
  }

  PaymentInputError? validate({
    required String name,
    required int amountMinor,
  }) {
    if (name.trim().isEmpty) return PaymentInputError.name;
    if (amountMinor <= 0) return PaymentInputError.amount;
    if (accountId == null) return PaymentInputError.account;
    return null;
  }

  /// Платёж из ввода (после [validate] без ошибок). Оплаченные до учёта —
  /// всего оплачено минус отмеченные.
  RecurringPayment toPayment({
    required int id,
    required String name,
    required int amountMinor,
    required int markCount,
    bool isArchived = false,
  }) {
    final int before = paidCount - markCount;
    return RecurringPayment(
      id: id,
      name: name.trim(),
      kind: kind,
      amountMinor: amountMinor,
      accountId: accountId!,
      categoryId: categoryId,
      schedule: schedule,
      startDate: startDate,
      totalCount: counted ? totalCount : null,
      paidBeforeCount: counted && before > 0 ? before : 0,
      reminder: reminder,
      isArchived: isArchived,
    );
  }

  /// Сколько платежей рассрочки осталось; без числа платежей — `null`.
  int? get remainingCount {
    final int? total = totalCount;
    if (!counted || total == null) return null;
    return total > paidCount ? total - paidCount : 0;
  }

  /// Дата последнего платежа рассрочки ([markCount] — отмеченные в Aqsha);
  /// без числа платежей — `null`.
  DateTime? lastDate({required int markCount}) => counted
      ? PaymentTimeline(
          payment: copyWith(
            accountId: accountId ?? 0,
          ).toPayment(id: 0, name: '-', amountMinor: 1, markCount: markCount),
          marks: const <PaymentMark>[],
        ).lastDueDate
      : null;

  /// Ближайшая дата платежа: не раньше [today] и даты начала.
  DateTime nextDate(DateTime today) =>
      schedule.firstOnOrAfter(today.isAfter(startDate) ? today : startDate);
}
