/// Шапка карты в выписке Freedom: «Выписка по карте Super Card … Номер
/// карты: **1707 … KZ00551Z000000001KZT KZT 929.46 ₸ … Краткое содержание».
class FreedomCardHead {
  const FreedomCardHead({this.lastDigits, this.product, this.balanceMinor});

  final String? lastDigits;
  final String? product;

  /// Остаток счёта в тенге; счёта в тенге нет — `null`.
  final int? balanceMinor;

  static final RegExp _digits = RegExp(r'Номер карты:\s*\*+\s*(\d{4})');
  static final RegExp _product = RegExp(
    r'Выписка по карте\s+(.+?)\s+за период',
  );

  /// Строка таблицы счетов: номер счёта, валюта, остаток (знак ₸ — не
  /// всегда).
  static final RegExp _kztBalance = RegExp(
    r'KZ[0-9A-Z]{10,}\s+KZT\s+(-?)(\d[\d,]*)\.(\d{2})',
  );

  /// [head] — текст от «Выписка по карте» до первой строки операций,
  /// пробелы схлопнуты.
  factory FreedomCardHead.parse(String head) {
    final RegExpMatch? balance = _kztBalance.firstMatch(head);
    return FreedomCardHead(
      lastDigits: _digits.firstMatch(head)?.group(1),
      product: _product.firstMatch(head)?.group(1)?.trim(),
      balanceMinor: balance == null
          ? null
          : (balance.group(1) == '-' ? -1 : 1) *
                (int.parse(balance.group(2)!.replaceAll(',', '')) * 100 +
                    int.parse(balance.group(3)!)),
    );
  }
}
