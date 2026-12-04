import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/ui/category_visuals.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/categories/domain/category.dart';
import 'package:aqsha/features/categories/presentation/cubit/category_form_cubit.dart';
import 'package:aqsha/features/categories/presentation/cubit/category_form_state.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late CategoriesRepositoryImpl repo;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = CategoriesRepositoryImpl(db);
  });
  tearDown(() => db.close());

  test('новая: одно имя копируется во второе, тип и вид — из формы', () async {
    final CategoryFormCubit c = CategoryFormCubit(repo);
    await c.load();
    c
      ..setType(EntryType.income)
      ..setIcon(Icons.work.codePoint)
      ..setColor(CategoryVisuals.colors[3]);
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        isA<CategoryFormReady>().having(
          (CategoryFormReady s) => s.nameMissing,
          'нет имени',
          isTrue,
        ),
        isA<CategoryFormReady>(),
        isA<CategoryFormDone>(),
      ]),
    );
    await c.save(nameRu: ' ', nameKk: '');
    await c.save(nameRu: 'Кэшбэк', nameKk: '');
    await states;

    final Category created =
        (await repo.watchCategories(type: EntryType.income).first).singleWhere(
          (Category c) => c.nameRu == 'Кэшбэк',
        );
    expect(
      (
        created.nameRu,
        created.nameKk,
        created.iconCodePoint,
        created.colorValue,
      ),
      ('Кэшбэк', 'Кэшбэк', Icons.work.codePoint, CategoryVisuals.colors[3]),
    );
    await c.close();
  });

  test('правка сохраняет цвет вне палитры и не меняет тип', () async {
    final Category gift =
        (await repo.watchCategories(type: EntryType.income).first).firstWhere(
          (Category c) => c.nameRu == 'Подарок',
        );
    final CategoryFormCubit c = CategoryFormCubit(repo);
    await c.load(categoryId: gift.id);
    final CategoryFormReady ready = c.state as CategoryFormReady;
    expect((ready.type, ready.colorValue), (EntryType.income, 0xFFAD1457));

    c.setType(EntryType.expense); // у сохранённой категории тип не меняется
    await c.save(nameRu: 'Подарки', nameKk: 'Сыйлықтар');

    final Category edited = (await repo.findCategory(gift.id))!;
    expect(
      (edited.nameRu, edited.nameKk, edited.type, edited.colorValue),
      ('Подарки', 'Сыйлықтар', EntryType.income, 0xFFAD1457),
    );
    await c.close();
  });

  test('в архив и восстановить', () async {
    final int id = await repo.createCategory(
      nameKk: 'Той',
      nameRu: 'Той',
      type: EntryType.expense,
    );
    final CategoryFormCubit c = CategoryFormCubit(repo);
    await c.load(categoryId: id);
    await c.archive();
    expect(c.state, isA<CategoryFormDone>());
    expect((await repo.findCategory(id))!.isArchived, isTrue);

    final CategoryFormCubit again = CategoryFormCubit(repo);
    await again.load(categoryId: id);
    await again.restore();
    expect((await repo.findCategory(id))!.isArchived, isFalse);
    await c.close();
    await again.close();
  });
}
