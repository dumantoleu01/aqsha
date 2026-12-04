import 'package:freezed_annotation/freezed_annotation.dart';

part 'month_left.freezed.dart';

/// Сколько осталось в месяце: доходы минус расходы и «≈ N ₸ в день» на
/// оставшиеся дни.
@freezed
abstract class MonthLeft with _$MonthLeft {
  const MonthLeft._();

  const factory MonthLeft({
    required int incomeMinor,
    required int expenseMinor,

    /// Дней до конца месяца, включая сегодня.
    required int daysLeft,
  }) = _MonthLeft;

  /// Остаток месяца; меньше нуля — потрачено больше, чем пришло.
  int get leftMinor => incomeMinor - expenseMinor;

  /// Примерно в день на оставшиеся дни, вниз до тиына; не меньше нуля.
  int get perDayMinor => leftMinor <= 0 ? 0 : leftMinor ~/ daysLeft;

  /// Доля дохода, которая ещё осталась, 0…1 (для полосы).
  double get shareLeft =>
      incomeMinor <= 0 ? 0 : (leftMinor / incomeMinor).clamp(0, 1);
}
