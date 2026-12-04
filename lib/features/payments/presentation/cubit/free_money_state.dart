import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../categories/domain/category.dart';
import '../../domain/due_payment.dart';
import '../../domain/free_until_payday.dart';

part 'free_money_state.freezed.dart';

@freezed
sealed class FreeMoneyState with _$FreeMoneyState {
  const factory FreeMoneyState.loading() = FreeMoneyLoading;

  /// «Свободно до зарплаты», ближайшие платежи (до трёх) и угадан ли день
  /// зарплаты по доходам.
  const factory FreeMoneyState.loaded({
    required FreeUntilPayday free,
    required List<DuePayment> upcoming,
    required bool paydayGuessed,
    required bool hasPayments,
    required Map<int, Category> categories,
  }) = FreeMoneyLoaded;
}
