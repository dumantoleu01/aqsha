import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums.dart';
import '../../../core/money/money.dart';

part 'account.freezed.dart';

final RegExp _lastDigits = RegExp(r'^\d{4}$');

/// [text] — ровно 4 цифры («0707»): годится в [Account.lastDigits].
bool isLastDigits(String text) => _lastDigits.hasMatch(text);

@freezed
abstract class Account with _$Account {
  const Account._();

  const factory Account({
    required int id,
    required String name,
    required AccountType type,
    @Default('KZT') String currency,
    @Default(0) int initialBalanceMinor,
    @Default(0) int balanceMinor,
    int? iconCodePoint,
    int? colorValue,
    @Default(false) bool isArchived,
    @Default(0) int sortOrder,

    /// Последние 4 цифры карты или счёта («1707»); `null` — не указаны.
    String? lastDigits,
  }) = _Account;

  /// Текущий баланс (стартовый + операции).
  Money get balance => Money(balanceMinor, currency: currency);

  /// «••1707» — как банк пишет карту; цифр нет — `null`.
  String? get digitsLabel => lastDigits == null ? null : '••$lastDigits';

  /// Стартовый остаток.
  Money get initialBalance => Money(initialBalanceMinor, currency: currency);
}
