/// За какой период выгружать операции.
enum CsvExportPeriod { thisYear, lastYear, allTime, custom }

/// Даты выгрузки `[start, end)` и имя файла.
class CsvExportRange {
  const CsvExportRange(this.start, this.end, this.fileName);

  final DateTime start;
  final DateTime end;
  final String fileName;
}

/// Период [period] на [today]: годы — целиком, «всё время» — без границ,
/// свой период — с [customStart] по [customEnd] включительно. Имя файла —
/// `aqsha_2026.csv`, `aqsha_all.csv`, `aqsha_2026-03-01_2026-03-31.csv`.
CsvExportRange csvExportRange(
  CsvExportPeriod period, {
  required DateTime today,
  DateTime? customStart,
  DateTime? customEnd,
}) {
  switch (period) {
    case CsvExportPeriod.thisYear:
      return _year(today.year);
    case CsvExportPeriod.lastYear:
      return _year(today.year - 1);
    case CsvExportPeriod.allTime:
      return CsvExportRange(DateTime(1900), DateTime(3000), 'aqsha_all.csv');
    case CsvExportPeriod.custom:
      final DateTime start = _day(customStart ?? today);
      final DateTime last = _day(customEnd ?? today);
      return CsvExportRange(
        start,
        DateTime(last.year, last.month, last.day + 1),
        'aqsha_${_iso(start)}_${_iso(last)}.csv',
      );
  }
}

CsvExportRange _year(int year) =>
    CsvExportRange(DateTime(year), DateTime(year + 1), 'aqsha_$year.csv');

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

String _iso(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';
