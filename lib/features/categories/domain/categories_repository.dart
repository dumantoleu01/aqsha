import '../../../core/enums.dart';
import 'category.dart';

abstract interface class CategoriesRepository {
  /// Активные категории, опционально только нужного типа (доход/расход).
  Stream<List<Category>> watchCategories({EntryType? type});

  /// Архивные категории обоих типов — для секции «Архив».
  Stream<List<Category>> watchArchivedCategories();

  /// Категория по id, в том числе архивная; `null` — нет такой.
  Future<Category?> findCategory(int id);

  Future<int> createCategory({
    required String nameKk,
    required String nameRu,
    required EntryType type,
    int? iconCodePoint,
    int? colorValue,
  });

  /// Сохраняет имена, значок, цвет и порядок. Тип не меняется: старые
  /// операции категории остаются своего типа.
  Future<void> updateCategory(Category category);

  Future<void> archiveCategory(int id);

  Future<void> restoreCategory(int id);
}
