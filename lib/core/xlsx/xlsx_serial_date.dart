/// Даты в Excel — «серийные» числа: дни от 30.12.1899 (на Mac в старых
/// книгах — от 01.01.1904), время — дробная часть дня.
library;

const int _secondsPerDay = 86400;

DateTime _epoch(bool date1904) =>
    date1904 ? DateTime.utc(1904) : DateTime.utc(1899, 12, 30);

/// Дата и время → серийное число. Часовой пояс не учитывается: в Excel его
/// нет, пишем то, что видно на экране.
num xlsxSerial(DateTime d) {
  final int days = DateTime.utc(
    d.year,
    d.month,
    d.day,
  ).difference(_epoch(false)).inDays;
  final int seconds = d.hour * 3600 + d.minute * 60 + d.second;
  return seconds == 0 ? days : days + seconds / _secondsPerDay;
}

/// Время дня → доля суток.
double xlsxTimeSerial(int hour, int minute, int second) =>
    (hour * 3600 + minute * 60 + second) / _secondsPerDay;

/// Серийное число → дата и время с точностью до секунды (без пояса).
DateTime xlsxSerialToDate(double serial, {bool date1904 = false}) {
  final int totalSeconds = (serial * _secondsPerDay).round();
  final DateTime utc = _epoch(date1904).add(Duration(seconds: totalSeconds));
  return DateTime(
    utc.year,
    utc.month,
    utc.day,
    utc.hour,
    utc.minute,
    utc.second,
  );
}

/// Номер колонки с нуля → буквы: 0 → `A`, 27 → `AB`.
String xlsxColumnName(int index) {
  final List<int> letters = <int>[];
  for (int n = index + 1; n > 0; n = (n - 1) ~/ 26) {
    letters.add(65 + (n - 1) % 26);
  }
  return String.fromCharCodes(letters.reversed);
}

/// Буквы колонки из адреса ячейки → номер с нуля: `AB12` → 27; букв нет
/// — `null`.
int? xlsxColumnIndex(String ref) {
  int column = 0;
  for (final int unit in ref.codeUnits) {
    final int upper = unit >= 97 && unit <= 122 ? unit - 32 : unit;
    if (upper < 65 || upper > 90) break;
    column = column * 26 + (upper - 64);
  }
  return column == 0 ? null : column - 1;
}

/// Формат ячейки — дата или время: встроенные 14–22, 27–36, 45–47,
/// 50–58 или свой [code] с буквами d, m, y, h, s вне кавычек и скобок
/// (`[h]` — время, `[Red]` и `[$-419]` — нет).
bool isXlsxDateFormat(int id, String? code) {
  if (code == null) {
    return (id >= 14 && id <= 22) ||
        (id >= 27 && id <= 36) ||
        (id >= 45 && id <= 47) ||
        (id >= 50 && id <= 58);
  }
  final String bare = code
      .replaceAll(RegExp(r'"[^"]*"'), '')
      .replaceAll(RegExp(r'\\.'), '')
      .replaceAll(RegExp(r'\[(h+|m+|s+)\]', caseSensitive: false), 'h')
      .replaceAll(RegExp(r'\[[^\]]*\]'), '');
  return RegExp('[dmyhs]', caseSensitive: false).hasMatch(bare);
}
