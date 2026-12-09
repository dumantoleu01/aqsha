import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/enums.dart';
import '../../domain/account.dart';

part 'account_form_state.freezed.dart';

/// Что не так с «Последними 4 цифрами».
enum AccountDigitsProblem {
  /// Не 4 цифры.
  short,

  /// Такие же у другого активного счёта ([AccountFormReady.digitsOwner]).
  taken,
}

@freezed
sealed class AccountFormState with _$AccountFormState {
  const factory AccountFormState.loading() = AccountFormLoading;

  /// Счёт для правки не найден.
  const factory AccountFormState.notFound() = AccountFormNotFound;

  const factory AccountFormState.ready({
    /// Счёт на правке; `null` — новый.
    Account? original,
    required AccountType type,
    @Default(false) bool nameMissing,
    AccountDigitsProblem? digitsProblem,

    /// Счёт, у которого уже есть эти цифры.
    String? digitsOwner,
    @Default(false) bool saving,
  }) = AccountFormReady;

  /// Сохранено, в архиве или восстановлено — форму можно закрывать.
  const factory AccountFormState.done() = AccountFormDone;
}
