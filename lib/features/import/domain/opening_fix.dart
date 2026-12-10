import 'package:freezed_annotation/freezed_annotation.dart';

part 'opening_fix.freezed.dart';

/// Поправка начального остатка своего счёта [accountId]: банк пишет
/// остаток на начало первого дня выписки [date] ([bankMinor]), а в Aqsha до
/// этого дня выходит другой. Начальный остаток [fromMinor] → [toMinor] —
/// и остаток на [date] совпадёт с банком. [apply] — галочка в предпросмотре.
@freezed
abstract class OpeningFix with _$OpeningFix {
  const factory OpeningFix({
    required int accountId,
    required DateTime date,
    required int bankMinor,
    required int fromMinor,
    required int toMinor,
    @Default(true) bool apply,
  }) = _OpeningFix;
}
