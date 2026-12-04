import 'package:freezed_annotation/freezed_annotation.dart';

part 'month_budget_status.freezed.dart';

/// Общий бюджет месяца на сегодня: сколько потрачено от лимита, сколько
/// осталось и «≈ N ₸ в день», а также темп — ровная линия от нуля до
/// лимита в последний день месяца.
@freezed
abstract class MonthBudgetStatus with _$MonthBudgetStatus {
  const MonthBudgetStatus._();

  const factory MonthBudgetStatus({
    required int limitMinor,
    required int spentMinor,

    /// Сегодняшнее число (с 1).
    required int day,
    required int daysInMonth,
  }) = _MonthBudgetStatus;

  factory MonthBudgetStatus.of({
    required int limitMinor,
    required int spentMinor,
    required DateTime today,
  }) => MonthBudgetStatus(
    limitMinor: limitMinor,
    spentMinor: spentMinor,
    day: today.day,
    daysInMonth: DateTime(today.year, today.month + 1, 0).day,
  );

  /// Осталось до лимита; меньше нуля — перерасход.
  int get remainingMinor => limitMinor - spentMinor;

  bool get isOver => spentMinor > limitMinor;

  /// Заполнение кольца, 0…1.
  double get share =>
      limitMinor <= 0 ? 0 : (spentMinor / limitMinor).clamp(0, 1).toDouble();

  /// Потрачено в целых процентах от лимита, половина — вверх.
  int get percentSpent => limitMinor <= 0
      ? 0
      : (spentMinor * 200 + limitMinor) ~/ (limitMinor * 2);

  /// Дней до конца месяца, включая сегодня.
  int get daysLeft => daysInMonth - day + 1;

  /// Остаток поровну на оставшиеся дни, вниз до тиына; не меньше нуля.
  int get perDayMinor => remainingMinor <= 0 ? 0 : remainingMinor ~/ daysLeft;

  /// Траты к концу сегодняшнего дня по темпу.
  int get paceMinor => limitMinor * day ~/ daysInMonth;

  /// Траты минус темп: больше нуля — тратим быстрее темпа.
  int get paceDeltaMinor => spentMinor - paceMinor;

  /// Где на кольце риска темпа: доля прошедших дней, 0…1.
  double get paceShare => day / daysInMonth;
}
