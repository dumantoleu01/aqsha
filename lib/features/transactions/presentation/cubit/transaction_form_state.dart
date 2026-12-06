import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/enums.dart';
import '../../../accounts/domain/account.dart';
import '../../../categories/domain/category.dart';
import '../../domain/saved_entry.dart';
import '../../domain/transaction.dart';
import '../../domain/transaction_input.dart';

part 'transaction_form_state.freezed.dart';

@freezed
sealed class TransactionFormState with _$TransactionFormState {
  const factory TransactionFormState.loading() = TransactionFormLoading;

  /// Открытую на правку операцию уже удалили.
  const factory TransactionFormState.notFound() = TransactionFormNotFound;

  const factory TransactionFormState.ready({
    required TransactionInput input,

    /// Счета для выбора: активные + архивные, если на них эта операция.
    required List<Account> accounts,

    /// Категории обоих типов: активные + архивная категория операции.
    required List<Category> categories,

    /// Операция на правке; `null` — новая.
    Transaction? original,
    TransactionInputError? error,
    @Default(false) bool saving,
  }) = TransactionFormReady;

  /// Сохранено или удалено — форму можно закрывать. [saved] — новая
  /// запись (для экрана «Записано»); у правки и удаления — `null`.
  const factory TransactionFormState.done({SavedEntry? saved}) =
      TransactionFormDone;
}

extension TransactionFormReadyView on TransactionFormReady {
  bool get isEditing => original != null;

  /// Баланс счёта [accountId] после сохранения: текущий без старой версии
  /// операции (если она подтверждена) плюс введённая. `null` — нет счёта.
  int? balanceAfter(int accountId) {
    final Account? account = accounts
        .where((Account a) => a.id == accountId)
        .firstOrNull;
    if (account == null) return null;
    final Transaction? old = original;
    final int oldEffect =
        old == null || old.status != TransactionStatus.confirmed
        ? 0
        : TransactionInput.of(old).effectOn(accountId);
    return account.balanceMinor - oldEffect + input.effectOn(accountId);
  }

  /// Категории для выбранного типа (у перевода категорий нет).
  List<Category> get categoriesOfType =>
      categories.where((Category c) => c.type == input.type).toList();
}
