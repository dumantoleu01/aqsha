import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums.dart';
import 'transaction.dart';

part 'transaction_input.freezed.dart';

/// Почему форму операции нельзя сохранить.
enum TransactionInputError {
  /// Сумма не больше нуля (или не число).
  amount,

  /// Не выбран счёт.
  account,

  /// Перевод: не выбран счёт-получатель.
  transferTarget,

  /// Перевод: со счёта и на счёт — один и тот же.
  sameAccounts,
}

/// То, что введено в форме операции (новой или правки).
@freezed
abstract class TransactionInput with _$TransactionInput {
  const TransactionInput._();

  const factory TransactionInput({
    required EntryType type,
    required DateTime date,
    int? accountId,

    /// Перевод: на какой счёт.
    int? transferAccountId,
    int? categoryId,
    @Default(0) int amountMinor,
    String? note,
  }) = _TransactionInput;

  /// Поля сохранённой операции — для правки.
  factory TransactionInput.of(Transaction t) => TransactionInput(
    type: t.type,
    date: t.date,
    accountId: t.accountId,
    transferAccountId: t.transferAccountId,
    categoryId: t.categoryId,
    amountMinor: t.amountMinor,
    note: t.note,
  );

  bool get isTransfer => type == EntryType.transfer;

  /// Первая проблема ввода или `null`, если можно сохранять.
  TransactionInputError? validate() {
    if (amountMinor <= 0) return TransactionInputError.amount;
    if (accountId == null) return TransactionInputError.account;
    if (!isTransfer) return null;
    if (transferAccountId == null) return TransactionInputError.transferTarget;
    if (transferAccountId == accountId) {
      return TransactionInputError.sameAccounts;
    }
    return null;
  }

  /// Как эта операция меняет баланс счёта [id], в тиынах: доход «+»,
  /// расход и перевод со счёта «−», перевод на счёт «+».
  int effectOn(int id) {
    int effect = 0;
    if (id == accountId) {
      effect += type == EntryType.income ? amountMinor : -amountMinor;
    }
    if (isTransfer && id == transferAccountId) effect += amountMinor;
    return effect;
  }

  /// Другой день, то же время суток: запись задним числом встаёт в ленту
  /// дня в привычном порядке.
  TransactionInput withDay(DateTime day) => copyWith(
    date: DateTime(
      day.year,
      day.month,
      day.day,
      date.hour,
      date.minute,
      date.second,
    ),
  );

  /// Ввод поверх [base]: у перевода нет категории, у дохода и расхода — счёта
  /// перевода. Место, источник и хэш остаются от [base]. Только после
  /// [validate] без ошибок.
  Transaction applyTo(Transaction base) => base.copyWith(
    type: type,
    date: date,
    accountId: accountId!,
    transferAccountId: isTransfer ? transferAccountId : null,
    categoryId: isTransfer ? null : categoryId,
    amountMinor: amountMinor,
    note: note,
  );
}
