import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums.dart';

part 'card_target.freezed.dart';

/// Куда записать строки карты выписки.
@freezed
sealed class CardTarget with _$CardTarget {
  /// В свой счёт [accountId].
  const factory CardTarget.existing(int accountId) = ExistingCardAccount;

  /// В новый счёт — создаётся вместе с операциями.
  const factory CardTarget.create(PlannedStatementAccount account) =
      CreateCardAccount;

  /// Строки карты не записывать.
  const factory CardTarget.skip() = SkipCard;
}

/// Новый счёт для карты: «Freedom ••1707», тип «Карта», тенге.
@freezed
abstract class PlannedStatementAccount with _$PlannedStatementAccount {
  const factory PlannedStatementAccount({
    required String name,
    required String lastDigits,
    @Default(AccountType.card) AccountType type,

    /// Остаток в банке на конец выписки; `null` — банк не написал.
    int? balanceMinor,
  }) = _PlannedStatementAccount;
}
