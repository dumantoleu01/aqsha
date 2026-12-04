import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../core/database/app_database.dart';
import '../../../core/enums.dart';
import '../domain/categories_repository.dart';
import '../domain/category.dart';

@LazySingleton(as: CategoriesRepository)
class CategoriesRepositoryImpl implements CategoriesRepository {
  CategoriesRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Category>> watchCategories({EntryType? type}) =>
      _watch(archived: false, type: type);

  @override
  Stream<List<Category>> watchArchivedCategories() => _watch(archived: true);

  Stream<List<Category>> _watch({required bool archived, EntryType? type}) {
    final SimpleSelectStatement<$CategoriesTable, CategoryRow> query =
        _db.select(_db.categories)
          ..where(($CategoriesTable t) => t.isArchived.equals(archived));
    if (type != null) {
      query.where(($CategoriesTable t) => t.type.equalsValue(type));
    }
    query.orderBy(<OrderClauseGenerator<$CategoriesTable>>[
      ($CategoriesTable t) => OrderingTerm(expression: t.sortOrder),
      ($CategoriesTable t) => OrderingTerm(expression: t.id),
    ]);
    return query.watch().map(
      (List<CategoryRow> rows) => rows.map(_map).toList(),
    );
  }

  @override
  Future<Category?> findCategory(int id) async {
    final CategoryRow? row = await (_db.select(
      _db.categories,
    )..where(($CategoriesTable t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : _map(row);
  }

  Category _map(CategoryRow r) => Category(
    id: r.id,
    nameKk: r.nameKk,
    nameRu: r.nameRu,
    type: r.type,
    iconCodePoint: r.iconCodePoint,
    colorValue: r.colorValue,
    isArchived: r.isArchived,
    sortOrder: r.sortOrder,
  );

  @override
  Future<int> createCategory({
    required String nameKk,
    required String nameRu,
    required EntryType type,
    int? iconCodePoint,
    int? colorValue,
  }) {
    return _db
        .into(_db.categories)
        .insert(
          CategoriesCompanion.insert(
            nameKk: nameKk,
            nameRu: nameRu,
            type: type,
            iconCodePoint: Value<int?>(iconCodePoint),
            colorValue: Value<int?>(colorValue),
          ),
        );
  }

  @override
  Future<void> updateCategory(Category category) async {
    await (_db.update(
      _db.categories,
    )..where(($CategoriesTable t) => t.id.equals(category.id))).write(
      CategoriesCompanion(
        nameKk: Value<String>(category.nameKk),
        nameRu: Value<String>(category.nameRu),
        iconCodePoint: Value<int?>(category.iconCodePoint),
        colorValue: Value<int?>(category.colorValue),
        sortOrder: Value<int>(category.sortOrder),
      ),
    );
  }

  @override
  Future<void> archiveCategory(int id) => _setArchived(id, archived: true);

  @override
  Future<void> restoreCategory(int id) => _setArchived(id, archived: false);

  Future<void> _setArchived(int id, {required bool archived}) async {
    await (_db.update(_db.categories)
          ..where(($CategoriesTable t) => t.id.equals(id)))
        .write(CategoriesCompanion(isArchived: Value<bool>(archived)));
  }
}
