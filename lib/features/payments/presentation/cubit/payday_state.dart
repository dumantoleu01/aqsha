import 'package:freezed_annotation/freezed_annotation.dart';

part 'payday_state.freezed.dart';

@freezed
sealed class PaydayState with _$PaydayState {
  const factory PaydayState.loading() = PaydayLoading;

  /// День зарплаты [day]; [guessed] — угадан по доходам, своего нет.
  const factory PaydayState.loaded({required int day, required bool guessed}) =
      PaydayLoaded;
}
