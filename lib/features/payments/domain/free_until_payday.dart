import 'package:freezed_annotation/freezed_annotation.dart';

import 'due_status.dart';
import 'payment_due.dart';
import 'payment_timeline.dart';

part 'free_until_payday.freezed.dart';

/// «Свободно до зарплаты»: деньги на счетах ([balanceMinor] — наличные и
/// карты) минус неоплаченные обязательные платежи до дня зарплаты
/// [payday] (включая просроченные) и «≈ N ₸ в день» до неё.
///
/// Баланс счетов уже учитывает все доходы и траты, поэтому зарплата в
/// середине месяца считается честно: её остаток лежит на счетах.
@freezed
abstract class FreeUntilPayday with _$FreeUntilPayday {
  const FreeUntilPayday._();

  const factory FreeUntilPayday({
    /// Сегодня (полночь).
    required DateTime today,
    required DateTime payday,
    required int balanceMinor,

    /// Суммы неоплаченных платежей до зарплаты — по дате.
    required List<int> obligationAmounts,
  }) = _FreeUntilPayday;

  /// Из платежей [timelines]: что из них не оплачено до [payday].
  factory FreeUntilPayday.compute({
    required DateTime today,
    required DateTime payday,
    required int balanceMinor,
    required List<PaymentTimeline> timelines,
  }) {
    final List<(PaymentDue, int)> dues = <(PaymentDue, int)>[
      for (final PaymentTimeline t in timelines)
        for (final PaymentDue due in t.upcomingUntil(today, payday))
          (due, t.payment.amountMinor),
    ]..sort((a, b) => a.$1.date.compareTo(b.$1.date));
    return FreeUntilPayday(
      today: DateTime(today.year, today.month, today.day),
      payday: payday,
      balanceMinor: balanceMinor,
      obligationAmounts: <int>[for (final (_, int amount) in dues) amount],
    );
  }

  int get obligationsMinor =>
      obligationAmounts.fold(0, (int sum, int a) => sum + a);

  /// Свободно: меньше нуля — платежей больше, чем денег.
  int get freeMinor => balanceMinor - obligationsMinor;

  /// Дней до зарплаты, включая сегодня (не меньше 1).
  int get daysLeft {
    final int days = daysBetween(today, payday);
    return days < 1 ? 1 : days;
  }

  /// ≈ в день до зарплаты, вниз до тиына; не меньше нуля.
  int get perDayMinor => freeMinor <= 0 ? 0 : freeMinor ~/ daysLeft;

  /// Доля свободного в «свободно + платежи», 0…1 (для полосы).
  double get freeShare {
    final int free = freeMinor < 0 ? 0 : freeMinor;
    final int total = free + obligationsMinor;
    return total == 0 ? 0 : free / total;
  }
}
