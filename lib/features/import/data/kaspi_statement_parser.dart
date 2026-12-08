import '../../../core/enums.dart';
import '../domain/parsed_entry.dart';
import '../domain/statement_parser.dart';

/// Парсер текста выписки Kaspi (Kaspi Gold и депозит; ru, kk, en).
///
/// Две раскладки одной строки таблицы:
/// ```
/// 29.06.26            ← наш извлекатель (Syncfusion): дата отдельно,
/// - 4 000,00 ₸           дальше сумма, операция и детали — по строкам
/// Аударым
///     Омиргуль М.
///
/// 30.03.23- 4 093,24 ₸   Покупка      ZOOM.US    ← всё в одной строке
/// 01.05.23+1 258,66 ₸Вознаграждение298 910,89 ₸  ← депозит: в конце остаток
/// ```
/// Строки баланса вида `29.05.26ж. қолжетімді:` — не операции: после даты
/// должна идти сумма или конец строки. Выбирает его `BankStatementParser`.
class KaspiStatementParser implements StatementParser {
  /// Дата в начале строки, дальше — сумма или ничего.
  static final RegExp _dateStart = RegExp(
    r'^(\d{2})\.(\d{2})\.(\d{2,4})(?=\s*[+\-−]|\s*$)',
  );

  /// Знак, число с разделителями тысяч и опц. копейками, ₸/тг; затем остаток строки.
  static final RegExp _amount = RegExp(
    r'^\s*([+\-−])\s*(\d[\d\s]*(?:[.,]\d{1,2})?)\s*(?:₸|тг|тенге)(.*)$',
    caseSensitive: false,
  );

  /// Остаток на депозите после операции: `Вознаграждение298 910,89 ₸`.
  static final RegExp _trailingBalance = RegExp(
    r'\s*-?\d[\d\s]*(?:,\d{1,2})?\s*₸\s*$',
  );

  /// Операции из колонки «Операция»; длинные — раньше коротких.
  static const List<String> _operations = <String>[
    'Зат сатып алу',
    'Replenishment',
    'Вознаграждение',
    'Withdrawals',
    'Пополнение',
    'Purchases',
    'Толықтыру',
    'Transfers',
    'Ақша алу',
    'Аударым',
    'Перевод',
    'Покупка',
    'Платеж',
    'Платёж',
    'Снятие',
    'Возврат',
    'Разное',
    'Əртүрлі',
    'Others',
  ];

  @override
  List<ParsedEntry> parse(String text) {
    final List<String> lines = text
        .split('\n')
        .map((String l) => l.trim())
        .where((String l) => l.isNotEmpty)
        .toList();

    final List<ParsedEntry> result = <ParsedEntry>[];
    for (int i = 0; i < lines.length; i++) {
      final ParsedEntry? entry = _entryAt(lines, i);
      if (entry != null) result.add(entry);
    }
    return result;
  }

  ParsedEntry? _entryAt(List<String> lines, int i) {
    final RegExpMatch? dm = _dateStart.firstMatch(lines[i]);
    if (dm == null) return null;
    final DateTime? date = _parseDate(dm);
    if (date == null) return null;

    final String sameLine = lines[i].substring(dm.end);
    final bool inline = sameLine.trim().isNotEmpty;
    if (!inline && i + 1 >= lines.length) return null;
    final RegExpMatch? am = _amount.firstMatch(
      inline ? sameLine : lines[i + 1],
    );
    if (am == null) return null;
    final int? amountMinor = _amountToMinor(am.group(2)!);
    if (amountMinor == null) return null;

    final String rest = am.group(3)!.replaceFirst(_trailingBalance, '').trim();
    final String desc = rest.isNotEmpty
        ? _describe(rest)
        : _fromNextLines(lines, i + 2);
    return ParsedEntry(
      date: date,
      amountMinor: amountMinor,
      type: am.group(1) == '+' ? EntryType.income : EntryType.expense,
      description: desc.isEmpty ? 'Kaspi' : desc,
    );
  }

  /// Детали без названия операции; нет деталей — сама операция.
  static String _describe(String rest) {
    for (final String op in _operations) {
      if (!rest.startsWith(op)) continue;
      final String details = rest.substring(op.length).trim();
      return details.isEmpty ? op : details;
    }
    final List<String> columns = rest.split(RegExp(r'\s{2,}'));
    return columns.length > 1 ? columns.sublist(1).join(' ') : rest;
  }

  /// Раскладка «по строкам»: операция в строке [index], детали — в следующей.
  String _fromNextLines(List<String> lines, int index) {
    final String op = _cleanField(lines, index);
    final String detail = _cleanField(lines, index + 1);
    return detail.isNotEmpty ? detail : op;
  }

  /// Возвращает строку [index], если она существует и не является
  /// датой/суммой (т.е. это текст операции или детали).
  String _cleanField(List<String> lines, int index) {
    if (index >= lines.length) return '';
    final String s = lines[index];
    if (_dateStart.hasMatch(s) || _amount.hasMatch(s)) return '';
    return s;
  }

  int? _amountToMinor(String raw) {
    final String numStr = raw
        .replaceAll(RegExp(r'\s'), '')
        .replaceAll(',', '.');
    final double? major = double.tryParse(numStr);
    if (major == null) return null;
    final int minor = (major * 100).round();
    return minor == 0 ? null : minor;
  }

  DateTime? _parseDate(RegExpMatch m) {
    final int d = int.parse(m.group(1)!);
    final int mo = int.parse(m.group(2)!);
    int y = int.parse(m.group(3)!);
    if (y < 100) y += 2000;
    if (mo < 1 || mo > 12 || d < 1 || d > 31) return null;
    return DateTime(y, mo, d);
  }
}
