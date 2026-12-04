import 'package:freezed_annotation/freezed_annotation.dart';

part 'overall_budget_form_state.freezed.dart';

/// Форма общего бюджета месяца: текущий лимит, ввод с ошибкой, сохранение.
@freezed
abstract class OverallBudgetFormState with _$OverallBudgetFormState {
  const factory OverallBudgetFormState({
    /// Текущий лимит прочитан из БД.
    @Default(false) bool loaded,

    /// Лимит общего бюджета сейчас; не задан — `null`.
    int? currentLimitMinor,

    /// Ввод — не сумма больше нуля.
    @Default(false) bool invalid,
    @Default(false) bool saving,

    /// Сохранено или удалено — форму можно закрывать.
    @Default(false) bool saved,
  }) = _OverallBudgetFormState;
}
