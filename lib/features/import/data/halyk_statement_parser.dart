import '../../../core/enums.dart';
import '../domain/parsed_entry.dart';
import '../domain/statement_parser.dart';
import 'statement_head.dart';

/// Парсер текста PDF-выписки Halyk (приложение Halyk → карта → период → PDF).
///
/// Строка таблицы (по выпискам 2024–2025, тесты ZenPlugins):
/// ```
/// 16.07.2024 16.07.2024 Операция оплаты у коммерсанта DIONA SHOP
/// - 5 129,00 KZT 0,00 - 5 129,00 0,00 440563******1111
/// ```
/// Дата проведения · дата обработки · описание · сумма операции · валюта ·
/// приход · расход в валюте счёта · комиссия · карта или счёт.
/// Переносы строк и порядок строк в ячейке не важны: текст склеивается в
/// одну строку, операции режутся по паре дат.
class HalykStatementParser implements StatementParser {
  const HalykStatementParser();

  static final RegExp _marker = RegExp(
    r'HSBKKZKX|Народный\s+Банк\s+Казахстана|Қазақстан\s+Халық\s+Банкі|'
    r'Halyk\s+Bank\s+of\s+Kazakhstan',
    caseSensitive: false,
    unicode: true,
  );
  static final RegExp _rowStart = RegExp(
    r'(\d{2})\.(\d{2})\.(\d{4}) \d{2}\.\d{2}\.\d{4} ',
  );
  static const String _num = r'(-?) ?(\d[\d ]*,\d{2})';
  static final RegExp _row = RegExp(
    '^(.+?) $_num (?:([A-Z]{3}) )?$_num $_num $_num(?: |\$)',
  );
  static final RegExp _accountCurrency = RegExp(
    r'Валюта\s+счета:\s*([A-Z]{3})',
  );
  static final RegExp _merchantPrefix = RegExp(
    r'^Операция\s+оплаты\s+у\s+коммерсанта\s+',
  );

  /// Где в шапке назван Halyk; `null` — это не выписка Halyk.
  static int? markerAt(String text) => bankMarkerAt(text, _marker);

  static bool recognizes(String text) => markerAt(text) != null;

  @override
  List<ParsedEntry> parse(String raw) {
    final String text = raw.replaceAll(RegExp(r'\s+'), ' ');
    final String? currency = _accountCurrency.firstMatch(text)?.group(1);
    if (currency != null && currency != 'KZT') return <ParsedEntry>[];

    final List<RegExpMatch> starts = _rowStart.allMatches(text).toList();
    final List<ParsedEntry> result = <ParsedEntry>[];
    for (int i = 0; i < starts.length; i++) {
      final int end = i + 1 < starts.length ? starts[i + 1].start : text.length;
      final RegExpMatch? row = _row.firstMatch(
        text.substring(starts[i].end, end),
      );
      if (row == null) continue;
      final bool foreignRow = row.group(4) != null && row.group(4) != 'KZT';
      if (currency == null && foreignRow) continue; // мультивалютный счёт
      result.addAll(_entries(_date(starts[i]), row));
    }
    return result;
  }

  /// Операция, а у перевода с комиссией — ещё и комиссия отдельной строкой:
  /// так сумма совпадает с пушем, а остаток — с банком.
  List<ParsedEntry> _entries(DateTime date, RegExpMatch row) {
    final String desc = _describe(row.group(1)!);
    final int operation = _minor(row.group(3)!);
    final int income = _minor(row.group(6)!);
    final int expense = _minor(row.group(8)!);
    final int fee = _minor(row.group(10)!);
    ParsedEntry entry(EntryType type, int amount, String description) =>
        ParsedEntry(
          date: date,
          amountMinor: amount,
          type: type,
          description: description,
        );

    final List<ParsedEntry> out = <ParsedEntry>[];
    if (income > 0) out.add(entry(EntryType.income, income, desc));
    int hiddenFee = 0;
    if (income == 0 && expense > 0) {
      final bool feeInside =
          row.group(4) == 'KZT' && operation > 0 && expense > operation;
      final int base = feeInside ? operation : expense;
      hiddenFee = expense - base;
      out.add(entry(EntryType.expense, base, desc));
    }
    final int allFees = hiddenFee + fee;
    if (allFees > 0) {
      final bool onlyFee = income == 0 && expense == 0;
      out.add(
        entry(EntryType.expense, allFees, onlyFee ? desc : 'Комиссия: $desc'),
      );
    }
    return out;
  }

  static String _describe(String raw) => raw
      .replaceFirst(_merchantPrefix, '')
      .replaceFirst(RegExp(r'\s*Regular Charge$'), '')
      .trim();

  static int _minor(String number) =>
      int.parse(number.replaceAll(RegExp(r'\D'), ''));

  static DateTime _date(RegExpMatch m) => DateTime(
    int.parse(m.group(3)!),
    int.parse(m.group(2)!),
    int.parse(m.group(1)!),
  );
}
