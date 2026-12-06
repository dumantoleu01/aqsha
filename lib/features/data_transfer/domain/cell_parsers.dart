import '../../../core/enums.dart';

/// Даты из CSV: `дд.мм.гггг`, `гггг-мм-дд`, `дд/мм/гггг`, `мм/дд/гггг`
/// (порядок «/» — по колонке), с временем `чч:мм[:сс]` в той же ячейке или
/// в отдельной.
class CellDateReader {
  const CellDateReader({this.monthFirst = false});

  /// Порядок для дат через «/» по образцам колонки: первое число больше 12
  /// — день первым, второе — месяц первым; неясно — день первым (так
  /// пишут в Казахстане).
  factory CellDateReader.forSamples(Iterable<String> samples) {
    bool dayFirstSeen = false;
    bool monthFirstSeen = false;
    for (final String s in samples) {
      final RegExpMatch? m = _slash.firstMatch(s.trim());
      if (m == null) continue;
      if (int.parse(m.group(1)!) > 12) dayFirstSeen = true;
      if (int.parse(m.group(2)!) > 12) monthFirstSeen = true;
    }
    return CellDateReader(monthFirst: monthFirstSeen && !dayFirstSeen);
  }

  /// Даты через «/» — месяц первым (`12/25/2026`).
  final bool monthFirst;

  static final RegExp _iso = RegExp(r'^(\d{4})[-./](\d{1,2})[-./](\d{1,2})');
  static final RegExp _dotted = RegExp(
    r'^(\d{1,2})[.-](\d{1,2})[.-](\d{4}|\d{2})\b',
  );
  static final RegExp _slash = RegExp(r'^(\d{1,2})/(\d{1,2})/(\d{4}|\d{2})\b');
  static final RegExp _time = RegExp(r'(\d{1,2}):(\d{2})');

  /// Дата из [cell] (и время из [time], если колонки раздельные);
  /// не дата — `null`.
  DateTime? read(String cell, {String? time}) {
    final String s = cell.trim();
    final (int, int, int)? ymd = _ymd(s);
    if (ymd == null) return null;
    final (int y, int m, int d) = ymd;
    if (m < 1 || m > 12 || d < 1 || d > DateTime(y, m + 1, 0).day) {
      return null;
    }
    final RegExpMatch? t = _time.firstMatch(time ?? _afterDate(s));
    final int hour = t == null ? 0 : int.parse(t.group(1)!);
    final int minute = t == null ? 0 : int.parse(t.group(2)!);
    if (hour > 23 || minute > 59) return DateTime(y, m, d);
    return DateTime(y, m, d, hour, minute);
  }

  (int, int, int)? _ymd(String s) {
    final RegExpMatch? iso = _iso.firstMatch(s);
    if (iso != null) return (_n(iso, 1), _n(iso, 2), _n(iso, 3));
    final RegExpMatch? dotted = _dotted.firstMatch(s);
    if (dotted != null) {
      return (_year(_n(dotted, 3)), _n(dotted, 2), _n(dotted, 1));
    }
    final RegExpMatch? slash = _slash.firstMatch(s);
    if (slash == null) return null;
    final int a = _n(slash, 1);
    final int b = _n(slash, 2);
    final int y = _year(_n(slash, 3));
    return monthFirst ? (y, a, b) : (y, b, a);
  }

  /// Хвост ячейки после даты — там может быть время.
  static String _afterDate(String s) {
    final int space = s.indexOf(RegExp('[ T]'));
    return space < 0 ? '' : s.substring(space);
  }

  static int _n(RegExpMatch m, int group) => int.parse(m.group(group)!);

  static int _year(int y) => y < 100 ? 2000 + y : y;
}

/// Сумма из CSV в тиынах со знаком: `1 234,56`, `1234.56`, `-2 500`,
/// `−2 500` (типографский минус), неразрывные пробелы, знак или код валюты,
/// `(1 500)` — минус. Разделитель тысяч узнаётся по положению: из двух
/// разных знаков дробный — последний, а одиночный знак перед ровно тремя
/// цифрами — тысячи (у тенге два знака после запятой). Не число — `null`.
int? parseCellAmountMinor(String cell) {
  String s = cell.trim();
  bool negative = false;
  if (s.startsWith('(') && s.endsWith(')')) {
    negative = true;
    s = s.substring(1, s.length - 1);
  }
  s = s
      .replaceAll(RegExp('[\u2212\u2013]'), '-')
      .replaceAll(RegExp(r'[^0-9.,+\-]'), '');
  if (s.startsWith('-') || s.endsWith('-')) negative = !negative;
  s = s.replaceAll(RegExp(r'[+\-]'), '');
  if (!RegExp(r'^\d[\d.,]*$').hasMatch(s)) return null;

  final (String whole, String fraction) = _splitDecimal(s);
  final int? major = int.tryParse(whole.isEmpty ? '0' : whole);
  if (major == null) return null;
  final int minor = major * 100 + _fractionMinor(fraction);
  return negative ? -minor : minor;
}

/// Целая и дробная части без разделителей тысяч.
(String, String) _splitDecimal(String s) {
  final int dot = s.lastIndexOf('.');
  final int comma = s.lastIndexOf(',');
  if (dot < 0 && comma < 0) return (s, '');
  if (dot >= 0 && comma >= 0) {
    final int at = dot > comma ? dot : comma;
    return (
      s.substring(0, at).replaceAll(RegExp('[.,]'), ''),
      s.substring(at + 1),
    );
  }
  final String sep = dot >= 0 ? '.' : ',';
  final int at = dot >= 0 ? dot : comma;
  final String tail = s.substring(at + 1);
  final bool thousands =
      s.indexOf(sep) != at || (tail.length == 3 && s.substring(0, at) != '0');
  if (thousands) return (s.replaceAll(sep, ''), '');
  return (s.substring(0, at), tail);
}

/// Дробная часть → тиыны: «5» — 50, «56» — 56, «567» — 57.
int _fractionMinor(String fraction) {
  if (fraction.isEmpty) return 0;
  final String padded = '${fraction}00';
  final int cents = int.parse(padded.substring(0, 2));
  final bool roundUp = fraction.length > 2 && int.parse(fraction[2]) >= 5;
  return cents + (roundUp ? 1 : 0);
}

/// Тип операции по слову в колонке «Тип» (ru, kk, en); непонятно — `null`.
EntryType? parseCellEntryType(String cell) {
  final String s = cell.trim().toLowerCase();
  if (s.isEmpty) return null;
  for (final MapEntry<EntryType, List<String>> rule in _typeWords.entries) {
    if (rule.value.any(s.startsWith)) return rule.key;
  }
  return null;
}

const Map<EntryType, List<String>> _typeWords = <EntryType, List<String>>{
  EntryType.expense: <String>['расход', 'трат', 'шығ', 'expense', 'spend'],
  EntryType.income: <String>['доход', 'приход', 'кіріс', 'income'],
  EntryType.transfer: <String>['перевод', 'аудар', 'transfer'],
};
