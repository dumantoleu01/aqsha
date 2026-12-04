import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/calendar/calendar_month.dart';
import '../../../core/enums.dart';
import '../../transactions/domain/transaction_list_item.dart';
import 'period_range.dart';
import 'period_totals.dart';

part 'year_stats.freezed.dart';

/// Доход и расход одного месяца (переводы не входят).
@freezed
abstract class MonthStat with _$MonthStat {
  const MonthStat._();

  const factory MonthStat({
    required CalendarMonth month,
    required int incomeMinor,
    required int expenseMinor,
  }) = _MonthStat;

  /// Доход минус расход.
  int get balanceMinor => incomeMinor - expenseMinor;

  bool get isEmpty => incomeMinor == 0 && expenseMinor == 0;
}

/// Статистика года по месяцам: свежие сверху; у текущего года — по
/// текущий месяц. Плюс итог года.
@freezed
abstract class YearStats with _$YearStats {
  const YearStats._();

  const factory YearStats({
    required int year,
    required List<MonthStat> months,

    /// Можно листать на год вперёд (этот год — не последний).
    required bool canGoNext,
  }) = _YearStats;

  factory YearStats.of(
    Iterable<TransactionListItem> items, {
    required int year,
    required DateTime today,
  }) {
    final int lastMonth = year == today.year ? today.month : 12;
    MonthStat stat(int month) {
      final PeriodRange range = PeriodRange.of(
        PeriodType.month,
        DateTime(year, month),
      );
      return MonthStat(
        month: CalendarMonth(year, month),
        incomeMinor: totalIn(items, EntryType.income, range),
        expenseMinor: totalIn(items, EntryType.expense, range),
      );
    }

    return YearStats(
      year: year,
      months: <MonthStat>[for (int m = lastMonth; m >= 1; m--) stat(m)],
      canGoNext: year < today.year,
    );
  }

  int get incomeMinor =>
      months.fold(0, (int sum, MonthStat m) => sum + m.incomeMinor);

  int get expenseMinor =>
      months.fold(0, (int sum, MonthStat m) => sum + m.expenseMinor);

  int get balanceMinor => incomeMinor - expenseMinor;
}
