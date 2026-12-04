import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums.dart';

part 'transaction_filter.freezed.dart';

/// Поиск по записям: текст (заметка, место, категория на kk и ru или сумма)
/// и фильтры — счета, категории, типы, источники. Пустой набор фильтра —
/// без ограничения; разные фильтры складываются через «и».
@freezed
abstract class TransactionFilter with _$TransactionFilter {
  const TransactionFilter._();

  const factory TransactionFilter({
    @Default('') String text,
    @Default(<int>{}) Set<int> accountIds,
    @Default(<int>{}) Set<int> categoryIds,
    @Default(<EntryType>{}) Set<EntryType> types,
    @Default(<TransactionSource>{}) Set<TransactionSource> sources,
  }) = _TransactionFilter;

  /// Текст без пробелов по краям.
  String get query => text.trim();

  /// Искать нечего: ни текста, ни фильтров.
  bool get isEmpty =>
      query.isEmpty &&
      accountIds.isEmpty &&
      categoryIds.isEmpty &&
      types.isEmpty &&
      sources.isEmpty;
}
