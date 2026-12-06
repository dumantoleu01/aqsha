/// За какой период выгружать операции.
enum TableExportPeriod { thisYear, lastYear, allTime, custom }

/// Даты выгрузки `[start, end)`, период и имя файла без расширения.
class TableExportRange {
  const TableExportRange(this.period, this.start, this.end, this.baseName);

  final TableExportPeriod period;
  final DateTime start;
  final DateTime end;

  /// `aqsha_2026` — расширение добавляет формат.
  final String baseName;
}

/// Период [period] на [today]: годы — целиком, «всё время» — без границ,
/// свой период — с [customStart] по [customEnd] включительно. Имя файла —
/// `aqsha_2026`, `aqsha_all`, `aqsha_2026-03-01_2026-03-31`.
TableExportRange tableExportRange(
  TableExportPeriod period, {
  required DateTime today,
  DateTime? customStart,
  DateTime? customEnd,
}) {
  switch (period) {
    case TableExportPeriod.thisYear:
      return _year(period, today.year);
    case TableExportPeriod.lastYear:
      return _year(period, today.year - 1);
    case TableExportPeriod.allTime:
      return TableExportRange(
        period,
        DateTime(1900),
        DateTime(3000),
        'aqsha_all',
      );
    case TableExportPeriod.custom:
      final DateTime start = _day(customStart ?? today);
      final DateTime last = _day(customEnd ?? today);
      return TableExportRange(
        period,
        start,
        DateTime(last.year, last.month, last.day + 1),
        'aqsha_${_iso(start)}_${_iso(last)}',
      );
  }
}

TableExportRange _year(TableExportPeriod period, int year) =>
    TableExportRange(period, DateTime(year), DateTime(year + 1), 'aqsha_$year');

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

String _iso(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';
