/// Шапка выписки Kaspi: «ВЫПИСКА по Kaspi Gold за период с 30.11.26 по
/// 08.12.26 … Номер карты: *3228 … Доступно на 30.11.26 + 1 547,99 ₸ …
/// Доступно на 08.12.26 + 20 802,59 ₸». По-казахски остаток —
/// «29.05.26ж. қолжетімді: + 244,69 ₸».
///
/// Остаток «на 30.11» — до операций этого дня: остаток на конец минус
/// остаток на начало равен движению за весь период.
class KaspiCardHead {
  const KaspiCardHead({
    this.lastDigits,
    this.product,
    this.periodStart,
    this.openingMinor,
    this.closingMinor,
  });

  final String? lastDigits;

  /// «Kaspi Gold».
  final String? product;

  /// Первый день выписки.
  final DateTime? periodStart;

  /// Остаток на начало [periodStart]; банк не написал — `null`.
  final int? openingMinor;

  /// Остаток на конец выписки.
  final int? closingMinor;

  static final RegExp _digits = RegExp(
    r'(?:Номер карты|Карта нөмірі|Card number):\s*\*+\s*(\d{4})',
  );
  static final RegExp _period = RegExp(
    r'по\s+(Kaspi.*?)\s+за период с\s+(\d{2}\.\d{2}\.\d{2,4})\s+по\s+'
    r'(\d{2}\.\d{2}\.\d{2,4})',
  );
  static const String _amount = r'([+\-−])?\s*(\d[\d\s]*,\d{2})\s*₸';
  static final RegExp _availableRu = RegExp(
    r'Доступно на\s+(\d{2}\.\d{2}\.\d{2,4}):?\s*' + _amount,
  );
  static final RegExp _availableKk = RegExp(
    r'(\d{2}\.\d{2}\.\d{2,4})\s*ж\.\s*қолжетімді:?\s*' + _amount,
  );

  /// Остаток берём только по дате периода; периода нет — по самой ранней и
  /// самой поздней из двух и более дат (одна дата — не угадываем).
  factory KaspiCardHead.parse(String raw) {
    final String text = raw.replaceAll(RegExp(r'\s+'), ' ');
    final RegExpMatch? period = _period.firstMatch(text);
    final Map<DateTime, int> available = <DateTime, int>{
      for (final RegExpMatch m in <RegExpMatch>[
        ..._availableRu.allMatches(text),
        ..._availableKk.allMatches(text),
      ])
        if (_date(m.group(1)!) case final DateTime d) d: _minor(m),
    };
    final List<DateTime> dates = available.keys.toList()..sort();
    final bool guess = period == null && dates.length >= 2;
    final DateTime? start = period == null
        ? (guess ? dates.first : null)
        : _date(period.group(2)!);
    final DateTime? end = period == null
        ? (guess ? dates.last : null)
        : _date(period.group(3)!);
    return KaspiCardHead(
      lastDigits: _digits.firstMatch(text)?.group(1),
      product: period?.group(1)?.trim(),
      periodStart: start,
      openingMinor: available[start],
      closingMinor: available[end],
    );
  }

  static int _minor(RegExpMatch m) {
    final String digits = m.group(3)!.replaceAll(RegExp(r'[\s,]'), '');
    final int value = int.parse(digits);
    return m.group(2) == '-' || m.group(2) == '−' ? -value : value;
  }

  /// «30.11.26» или «30.11.2026».
  static DateTime? _date(String s) {
    final List<String> p = s.split('.');
    final int day = int.parse(p[0]);
    final int month = int.parse(p[1]);
    final int year = int.parse(p[2]);
    if (month < 1 || month > 12 || day < 1 || day > 31) return null;
    return DateTime(year < 100 ? 2000 + year : year, month, day);
  }
}
