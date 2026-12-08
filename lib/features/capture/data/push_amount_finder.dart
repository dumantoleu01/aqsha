import 'dart:math';

/// Знак, стоящий прямо перед суммой: «+15 000 ₸», «-2 600 ₸».
enum PushAmountSign { plus, minus }

/// Сумма операции в тенге, найденная в тексте пуша.
final class PushAmount {
  const PushAmount({
    required this.minor,
    required this.sign,
    required this.start,
    required this.end,
  });

  /// В тиынах.
  final int minor;

  /// `null` — у суммы нет знака.
  final PushAmountSign? sign;

  /// С какого символа текста начинается сумма (вместе со знаком).
  final int start;

  /// Символ сразу после валюты.
  final int end;
}

/// Ищет сумму операции в тексте пуша банка.
///
/// Правила (одинаковые в Dart и Swift, `PushAmount` в `CaptureIntents.swift`):
/// - валюта: ₸, тенге, тг, KZT или «т» (старые пуши Kaspi);
/// - число не продолжает номер карты или другое число: `*3235 12 934 ₸` → 12 934;
/// - тысячи — через пробел, копейки — через точку или запятую;
/// - сумма после «Доступно», «Остаток», «Баланс», «Лимит» — это не операция.
abstract final class PushAmountFinder {
  static final RegExp _amount = RegExp(
    r'(?:([+\-−–—])\s?)?(?<![\d*.,])'
    r'(\d{1,3}(?:[   ]\d{3})+|\d+)([.,]\d{1,2})?'
    r'\s*(?:₸|тенге|тг|kzt|т)(?!\p{L})',
    caseSensitive: false,
    unicode: true,
  );

  static final RegExp _balanceBefore = RegExp(
    r'(доступн|остат|баланс|лимит|на депозите|на сч[её]те|available|'
    r'dostupn|ostat|balance)\P{N}{0,15}$',
    caseSensitive: false,
    unicode: true,
  );

  /// Первая сумма операции или `null`.
  static PushAmount? first(String text) {
    for (final RegExpMatch m in _amount.allMatches(text)) {
      final String before = text.substring(max(0, m.start - 30), m.start);
      if (_balanceBefore.hasMatch(before)) continue;
      final int minor = _minor(m.group(2)!, m.group(3));
      if (minor <= 0) continue;
      return PushAmount(
        minor: minor,
        sign: _sign(m.group(1)),
        start: m.start,
        end: m.end,
      );
    }
    return null;
  }

  static int _minor(String whole, String? fraction) {
    final int major = int.parse(whole.replaceAll(RegExp(r'\D'), ''));
    final int cents = fraction == null
        ? 0
        : int.parse(fraction.substring(1).padRight(2, '0'));
    return major * 100 + cents;
  }

  static PushAmountSign? _sign(String? sign) => switch (sign) {
    null => null,
    '+' => PushAmountSign.plus,
    _ => PushAmountSign.minus,
  };
}
