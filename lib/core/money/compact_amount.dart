/// Разряд краткой суммы: тенге, тысячи или миллионы.
enum CompactScale { none, thousands, millions }

/// Краткая сумма для тесных мест (клетка календаря): цифры и разряд.
typedef CompactAmount = ({String digits, CompactScale scale});

/// Сумма [minor] (тиыны) кратко, без знака: до 1 000 ₸ — целые тенге,
/// до 10 000 ₸ — тысячи с десятыми («2,9»), дальше — целые тысячи («13»),
/// от миллиона — миллионы с десятыми до 10 млн. Округление — половина вверх,
/// «,0» не пишется. Подпись разряда («к», «мың», «млн») — в интерфейсе.
CompactAmount compactAmount(int minor) {
  final int tenge = (minor.abs() + 50) ~/ 100;
  if (tenge < 1000) return (digits: '$tenge', scale: CompactScale.none);
  final int thousandTenths = (tenge + 50) ~/ 100;
  if (thousandTenths < 100) {
    return (digits: _tenths(thousandTenths), scale: CompactScale.thousands);
  }
  final int thousands = (tenge + 500) ~/ 1000;
  if (thousands < 1000) {
    return (digits: '$thousands', scale: CompactScale.thousands);
  }
  final int millionTenths = (tenge + 50000) ~/ 100000;
  if (millionTenths < 100) {
    return (digits: _tenths(millionTenths), scale: CompactScale.millions);
  }
  return (
    digits: '${(tenge + 500000) ~/ 1000000}',
    scale: CompactScale.millions,
  );
}

/// Десятые доли: 29 → «2,9», 30 → «3».
String _tenths(int tenths) =>
    tenths % 10 == 0 ? '${tenths ~/ 10}' : '${tenths ~/ 10},${tenths % 10}';
