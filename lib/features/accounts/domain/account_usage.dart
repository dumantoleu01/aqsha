import 'package:freezed_annotation/freezed_annotation.dart';

import 'account.dart';

part 'account_usage.freezed.dart';

/// Что затронет удаление счёта: его операции (удалятся, черновики тоже),
/// переводы с другими счетами (останутся у них обычными операциями) и
/// регулярные платежи (перейдут на другой счёт).
@freezed
abstract class AccountUsage with _$AccountUsage {
  const factory AccountUsage({
    @Default(0) int entries,
    @Default(0) int transfers,
    @Default(0) int payments,
  }) = _AccountUsage;
}

/// Что покажет окно удаления: [usage] счёта и [heir] — на какой счёт уйдут
/// платежи; `null` — других активных счетов нет, удалить нельзя.
typedef AccountRemoval = ({AccountUsage usage, Account? heir});
