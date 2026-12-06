/// За какой период выгружать операции.
enum TableExportPeriod { thisYear, lastYear, allTime, custom }

/// Даты выгрузки `[start, end)` и имя файла.
class TableExportRange {
  const TableExportRange(this.start, this.end, this.fileName);

  final DateTime start;
  final DateTime end;
  final String fileName;
}

/// Период [period] на [today]: годы — целиком, «всё время» — без границ,
/// свой период — с [customStart] по [customEnd] включительно. Имя файла —
/// `aqsha_2026.csv`, `aqsha_all.csv`, `aqsha_2026-03-01_2026-03-31.csv`.
TableExportRange tableExportRange(
  TableExportPeriod period, {
  required DateTime today,
  DateTime? customStart,
  DateTime? customEnd,
}) {
  switch (period) {
    case TableExportPeriod.thisYear:
      return _year(today.year);
    case TableExportPeriod.lastYear:
      return _year(today.year - 1);
    case TableExportPeriod.allTime:
      return TableExportRange(DateTime(1900), DateTime(3000), 'aqsha_all.csv');
    case TableExportPeriod.custom:
      final DateTime start = _day(customStart ?? today);
      final DateTime last = _day(customEnd ?? today);
      return TableExportRange(
        start,
        DateTime(last.year, last.month, last.day + 1),
        'aqsha_${_iso(start)}_${_iso(last)}.csv',
      );
  }
}

TableExportRange _year(int year) =>
    TableExportRange(DateTime(year), DateTime(year + 1), 'aqsha_$year.csv');

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

String _iso(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';
