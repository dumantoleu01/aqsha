import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums.dart';
import '../../../core/money/money.dart';

part 'transaction_list_item.freezed.dart';

/// Read-модель для ленты операций (с присоединёнными данными счёта/категории).
@freezed
abstract class TransactionListItem with _$TransactionListItem {
  const TransactionListItem._();

  const factory TransactionListItem({
    required int id,
    required int amountMinor,
    required EntryType type,
    required DateTime date,
    required String accountName,
    @Default('KZT') String currency,
    String? note,
    String? merchant,

    /// Счёт операции (у перевода — откуда).
    int? accountId,

    /// Перевод: куда (id и имя счёта-получателя).
    int? transferAccountId,
    String? transferAccountName,

    /// Категория операции (у черновика — подсказанная).
    int? categoryId,
    @Default(TransactionSource.manual) TransactionSource source,
    String? categoryNameKk,
    String? categoryNameRu,
    int? categoryIconCodePoint,
    int? categoryColorValue,
  }) = _TransactionListItem;

  Money get amount => Money(amountMinor, currency: currency);

  bool get isExpense => type == EntryType.expense;

  bool get isTransfer => type == EntryType.transfer;

  String? categoryName(String languageCode) =>
      languageCode == 'kk' ? categoryNameKk : categoryNameRu;

  /// Перевод: «со счёта → на счёт».
  String get transferRoute => '$accountName → ${transferAccountName ?? '—'}';

  /// Заголовок записи: заметка → место → категория → «—». У перевода без
  /// заметки — «со счёта → на счёт».
  String title(String languageCode) {
    if (isTransfer) return note ?? transferRoute;
    return note ?? merchant ?? categoryName(languageCode) ?? '—';
  }
}
