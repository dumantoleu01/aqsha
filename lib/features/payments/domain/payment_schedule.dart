import 'package:equatable/equatable.dart';

import '../../../core/enums.dart';

/// Расписание обязательного платежа: каждый месяц в день [day], каждую
/// неделю в день недели [day] (`DateTime.monday`…`sunday`) или раз в год
/// [day]-го числа месяца [month]. Числа, которых нет в месяце (31-е, 29
/// февраля), сдвигаются на последний день месяца.
class PaymentSchedule extends Equatable {
  const PaymentSchedule({
    required this.frequency,
    required this.day,
    this.month = 1,
  });

  const PaymentSchedule.monthly(this.day)
    : frequency = PaymentFrequency.monthly,
      month = 1;

  const PaymentSchedule.weekly(int weekday)
    : frequency = PaymentFrequency.weekly,
      day = weekday,
      month = 1;

  const PaymentSchedule.yearly({required this.month, required this.day})
    : frequency = PaymentFrequency.yearly;

  final PaymentFrequency frequency;

  /// Число месяца (1…31) или день недели (1…7) у еженедельного.
  final int day;

  /// Месяц (1…12) — только у ежегодного.
  final int month;

  /// Первая дата платежа в день [from] или позже (полночь).
  DateTime firstOnOrAfter(DateTime from) {
    final DateTime date = DateTime(from.year, from.month, from.day);
    switch (frequency) {
      case PaymentFrequency.weekly:
        return DateTime(
          date.year,
          date.month,
          date.day + (day - date.weekday) % 7,
        );
      case PaymentFrequency.monthly:
        final DateTime inMonth = _clamped(date.year, date.month, day);
        return inMonth.isBefore(date)
            ? _clamped(date.year, date.month + 1, day)
            : inMonth;
      case PaymentFrequency.yearly:
        final DateTime inYear = _clamped(date.year, month, day);
        return inYear.isBefore(date)
            ? _clamped(date.year + 1, month, day)
            : inYear;
    }
  }

  /// Даты платежей с [from] включительно, по порядку, без конца. Каждая
  /// считается от своего месяца, поэтому после 28 февраля снова 31-е.
  Iterable<DateTime> occurrencesFrom(DateTime from) sync* {
    final DateTime first = firstOnOrAfter(from);
    for (int k = 0; ; k++) {
      yield switch (frequency) {
        PaymentFrequency.weekly => DateTime(
          first.year,
          first.month,
          first.day + 7 * k,
        ),
        PaymentFrequency.monthly => _clamped(first.year, first.month + k, day),
        PaymentFrequency.yearly => _clamped(first.year + k, month, day),
      };
    }
  }

  /// Ключ периода для отметки об оплате: `2026-12` (ежемесячно),
  /// `2026-12-07` (еженедельно), `2027` (ежегодно). Сменили число — отметки
  /// месяца и года остаются в силе.
  String periodOf(DateTime date) {
    final String y = '${date.year}';
    final String m = date.month.toString().padLeft(2, '0');
    return switch (frequency) {
      PaymentFrequency.monthly => '$y-$m',
      PaymentFrequency.weekly => '$y-$m-${date.day.toString().padLeft(2, '0')}',
      PaymentFrequency.yearly => y,
    };
  }

  /// День [day] месяца [month] года [year] или последний день месяца, если
  /// такого числа нет. [month] может выходить за 1…12.
  static DateTime _clamped(int year, int month, int day) {
    final int last = DateTime(year, month + 1, 0).day;
    return DateTime(year, month, day > last ? last : day);
  }

  @override
  List<Object?> get props => <Object?>[frequency, day, month];
}
