import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../categories/domain/category.dart';
import '../../../transactions/domain/transaction_list_item.dart';

part 'new_payments_state.freezed.dart';

@freezed
sealed class NewPaymentsState with _$NewPaymentsState {
  const factory NewPaymentsState.loading() = NewPaymentsLoading;

  const factory NewPaymentsState.loaded({
    /// Черновики автозаписи, свежие сверху.
    required List<TransactionListItem> drafts,

    /// Активные категории обоих типов.
    required List<Category> categories,

    /// Сколько подтверждённых операций по категориям — для частых чипов.
    required Map<int, int> usage,

    /// Дата самой свежей автозаписи (Apple Pay / пуш), `null` — не было.
    DateTime? lastCapturedAt,

    /// Явно выбранная пользователем категория: id черновика → id категории.
    @Default(<int, int>{}) Map<int, int> selected,
  }) = NewPaymentsLoaded;
}

/// Итог подтверждения — нужен, чтобы «Отменить» вернуло всё как было.
@freezed
abstract class ConfirmedPayment with _$ConfirmedPayment {
  const factory ConfirmedPayment({
    required int draftId,
    required int categoryId,
    int? previousCategoryId,
  }) = _ConfirmedPayment;
}
