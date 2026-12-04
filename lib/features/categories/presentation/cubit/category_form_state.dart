import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/enums.dart';
import '../../domain/category.dart';

part 'category_form_state.freezed.dart';

@freezed
sealed class CategoryFormState with _$CategoryFormState {
  const factory CategoryFormState.loading() = CategoryFormLoading;

  /// Категория для правки не найдена.
  const factory CategoryFormState.notFound() = CategoryFormNotFound;

  const factory CategoryFormState.ready({
    /// Категория на правке; `null` — новая.
    Category? original,

    /// Тип; у сохранённой категории не меняется.
    required EntryType type,
    int? iconCodePoint,
    int? colorValue,
    @Default(false) bool nameMissing,
    @Default(false) bool saving,
  }) = CategoryFormReady;

  /// Сохранено, в архиве или восстановлено — форму можно закрывать.
  const factory CategoryFormState.done() = CategoryFormDone;
}
