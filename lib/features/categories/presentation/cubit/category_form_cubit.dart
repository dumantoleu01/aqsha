import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/enums.dart';
import '../../../../core/ui/category_visuals.dart';
import '../../domain/categories_repository.dart';
import '../../domain/category.dart';
import 'category_form_state.dart';

/// Форма категории: новая или правка (имена, значок, цвет), в архив и
/// обратно.
@injectable
class CategoryFormCubit extends Cubit<CategoryFormState> {
  CategoryFormCubit(this._repo) : super(const CategoryFormState.loading());

  final CategoriesRepository _repo;

  /// [categoryId] — правка этой категории (в том числе архивной).
  Future<void> load({int? categoryId}) async {
    if (categoryId == null) {
      return _emit(
        CategoryFormState.ready(
          type: EntryType.expense,
          iconCodePoint: CategoryVisuals.icons.first.codePoint,
          colorValue: CategoryVisuals.colors.first,
        ),
      );
    }
    final Category? c = await _repo.findCategory(categoryId);
    _emit(
      c == null
          ? const CategoryFormState.notFound()
          : CategoryFormState.ready(
              original: c,
              type: c.type,
              iconCodePoint: c.iconCodePoint,
              colorValue: c.colorValue,
            ),
    );
  }

  /// Только для новой: у старых операций категории тип уже есть.
  void setType(EntryType type) => _update(
    (CategoryFormReady s) => s.original == null ? s.copyWith(type: type) : s,
  );

  void setIcon(int codePoint) =>
      _update((CategoryFormReady s) => s.copyWith(iconCodePoint: codePoint));

  void setColor(int value) =>
      _update((CategoryFormReady s) => s.copyWith(colorValue: value));

  /// Хватит одного имени — второе возьмёт его же.
  Future<void> save({required String nameRu, required String nameKk}) async {
    final CategoryFormState s = state;
    if (s is! CategoryFormReady || s.saving) return;
    String ru = nameRu.trim();
    String kk = nameKk.trim();
    if (ru.isEmpty && kk.isEmpty) return emit(s.copyWith(nameMissing: true));
    if (ru.isEmpty) ru = kk;
    if (kk.isEmpty) kk = ru;
    emit(s.copyWith(nameMissing: false, saving: true));
    final Category? original = s.original;
    if (original == null) {
      await _repo.createCategory(
        nameKk: kk,
        nameRu: ru,
        type: s.type,
        iconCodePoint: s.iconCodePoint,
        colorValue: s.colorValue,
      );
    } else {
      await _repo.updateCategory(
        original.copyWith(
          nameKk: kk,
          nameRu: ru,
          iconCodePoint: s.iconCodePoint,
          colorValue: s.colorValue,
        ),
      );
    }
    _emit(const CategoryFormState.done());
  }

  Future<void> archive() => _apply(_repo.archiveCategory);

  Future<void> restore() => _apply(_repo.restoreCategory);

  Future<void> _apply(Future<void> Function(int id) action) async {
    final CategoryFormState s = state;
    if (s is! CategoryFormReady) return;
    final Category? original = s.original;
    if (original == null) return;
    await action(original.id);
    _emit(const CategoryFormState.done());
  }

  void _update(CategoryFormReady Function(CategoryFormReady) change) {
    final CategoryFormState s = state;
    if (s is CategoryFormReady) emit(change(s));
  }

  void _emit(CategoryFormState next) {
    if (!isClosed) emit(next);
  }
}
