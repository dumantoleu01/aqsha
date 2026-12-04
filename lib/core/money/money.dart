import 'package:equatable/equatable.dart';
import 'package:intl/intl.dart';

/// Денежная сумма.
///
/// Хранится в **минорных единицах** (тиынах) как [int], чтобы исключить
/// ошибки округления double. 1 тенге = 100 тиын.
class Money extends Equatable {
  const Money(this.minorUnits, {this.currency = 'KZT'});

  /// Сумма из «больших» единиц (тенге): `Money.fromMajor(3500)`.
  factory Money.fromMajor(num major, {String currency = 'KZT'}) =>
      Money((major * 100).round(), currency: currency);

  static const Money zero = Money(0);

  /// Сумма из ввода пользователя в тенге: «3 500,5» → 3 500,50 ₸. Пробелы
  /// (и неразрывные) убираются, запятая — как точка; не число — `null`.
  static Money? tryParse(String text, {String currency = 'KZT'}) {
    final String cleaned = text
        .replaceAll(RegExp(r'[\s\u00A0]'), '')
        .replaceAll(',', '.');
    final double? major = double.tryParse(cleaned);
    return major == null ? null : Money.fromMajor(major, currency: currency);
  }

  final int minorUnits;
  final String currency;

  /// Значение в тенге (для форматирования/отображения).
  double get major => minorUnits / 100;

  /// Сумма для поля ввода: «3500», «3500.5» — без группировки и нулей.
  String get inputText {
    final int whole = minorUnits ~/ 100;
    final int cents = minorUnits.abs() % 100;
    if (cents == 0) return '$whole';
    final String fraction = cents.toString().padLeft(2, '0');
    return '$whole.${fraction.endsWith('0') ? fraction[0] : fraction}';
  }

  bool get isNegative => minorUnits < 0;
  bool get isZero => minorUnits == 0;

  Money operator +(Money other) {
    _assertSameCurrency(other);
    return Money(minorUnits + other.minorUnits, currency: currency);
  }

  Money operator -(Money other) {
    _assertSameCurrency(other);
    return Money(minorUnits - other.minorUnits, currency: currency);
  }

  Money operator -() => Money(-minorUnits, currency: currency);

  /// Сумма в целых тенге (половина — от нуля): для расчётных сумм вроде
  /// «≈ N ₸ в день», где тиыны — шум.
  Money roundedToMajor() {
    final int major = (minorUnits.abs() + 50) ~/ 100;
    return Money(major * 100 * minorUnits.sign, currency: currency);
  }

  /// Форматирует сумму с символом валюты, например `3 500 ₸`.
  String format({String locale = 'ru', String symbol = '₸'}) {
    final bool whole = minorUnits % 100 == 0;
    final NumberFormat formatter = NumberFormat.currency(
      locale: locale,
      symbol: symbol,
      decimalDigits: whole ? 0 : 2,
    );
    return formatter.format(major);
  }

  /// Со знаком через пробел: «− 4 750 ₸», «+ 1 250 ₸»; ноль — «0 ₸».
  String formatSigned() {
    final String abs = Money(minorUnits.abs(), currency: currency).format();
    if (minorUnits == 0) return abs;
    return '${minorUnits < 0 ? '− ' : '+ '}$abs';
  }

  void _assertSameCurrency(Money other) {
    assert(
      currency == other.currency,
      'Нельзя складывать разные валюты: $currency и ${other.currency}',
    );
  }

  @override
  List<Object?> get props => <Object?>[minorUnits, currency];

  @override
  String toString() => format();
}
