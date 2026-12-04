import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../categories/domain/category.dart';
import '../../domain/payments_overview.dart';

part 'payments_state.freezed.dart';

@freezed
sealed class PaymentsState with _$PaymentsState {
  const factory PaymentsState.loading() = PaymentsLoading;

  /// Сводка и категории расходов по id (значки строк).
  const factory PaymentsState.loaded({
    required PaymentsOverview overview,
    required Map<int, Category> categories,
  }) = PaymentsLoaded;
}
