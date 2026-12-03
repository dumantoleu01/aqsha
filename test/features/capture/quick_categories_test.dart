import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/capture/domain/quick_categories.dart';
import 'package:aqsha/features/categories/domain/category.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Category cat(int id) =>
      Category(id: id, nameKk: '$id', nameRu: '$id', type: EntryType.expense);
  final List<Category> cats = <Category>[for (int i = 1; i <= 6; i++) cat(i)];

  test('подсказанная первой, дальше частые по убыванию', () {
    expect(
      quickCategoryIds(
        categories: cats,
        usage: <int, int>{2: 5, 3: 9, 4: 1},
        suggestedId: 4,
      ),
      <int>[4, 3, 2],
    );
  });

  test('без подсказки — только частые, добивка в исходном порядке', () {
    expect(quickCategoryIds(categories: cats, usage: <int, int>{5: 2}), <int>[
      5,
      1,
      2,
    ]);
  });

  test('выбранная из «Ещё» встаёт после подсказанной', () {
    expect(
      quickCategoryIds(
        categories: cats,
        usage: <int, int>{2: 5},
        suggestedId: 1,
        selectedId: 6,
      ),
      <int>[1, 6, 2],
    );
  });

  test(
    'подсказка не из списка категорий (архивная/другой тип) игнорируется',
    () {
      expect(
        quickCategoryIds(
          categories: cats.take(2).toList(),
          usage: const <int, int>{},
          suggestedId: 99,
        ),
        <int>[1, 2],
      );
    },
  );
}
