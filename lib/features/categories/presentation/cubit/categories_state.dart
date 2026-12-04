import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/category.dart';

part 'categories_state.freezed.dart';

@freezed
sealed class CategoriesState with _$CategoriesState {
  const factory CategoriesState.loading() = CategoriesLoading;

  /// [archived] — архивные обоих типов, секция «Архив» внизу вкладки.
  const factory CategoriesState.loaded(
    List<Category> categories, {
    @Default(<Category>[]) List<Category> archived,
  }) = CategoriesLoaded;
}
