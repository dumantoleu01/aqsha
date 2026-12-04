import 'package:aqsha/features/dashboard/domain/category_fill.dart';
import 'package:aqsha/features/dashboard/domain/category_spending.dart';
import 'package:flutter_test/flutter_test.dart';

CategorySpending _spent(int? id, int totalMinor) =>
    CategorySpending(categoryId: id, nameRu: 'К$id', totalMinor: totalMinor);

void main() {
  test('до шести категорий с наибольшими тратами, без «без категории»', () {
    final List<CategoryFill> fills = topCategoryFills(
      spending: <CategorySpending>[
        _spent(1, 100),
        _spent(null, 5000),
        _spent(2, 900),
        _spent(3, 300),
        _spent(4, 700),
        _spent(5, 200),
        _spent(6, 800),
        _spent(7, 50),
      ],
      monthlyLimits: const <int, int>{},
      totalExpenseMinor: 9050,
    );
    expect(fills.map((CategoryFill f) => f.category.categoryId), <int>[
      2,
      6,
      4,
      3,
      5,
      1,
    ]);
  });

  test('с бюджетом — трата от месячного лимита, сверх лимита помечено', () {
    final List<CategoryFill> fills = topCategoryFills(
      spending: <CategorySpending>[_spent(1, 7200), _spent(2, 12000)],
      monthlyLimits: const <int, int>{1: 10000, 2: 10000},
      totalExpenseMinor: 19200,
    );
    final CategoryFill over = fills[0];
    final CategoryFill under = fills[1];
    expect(over.category.categoryId, 2);
    expect(over.hasBudget, isTrue);
    expect(over.ratio, closeTo(1.2, 1e-9));
    expect(over.percent, 120);
    expect(over.isOver, isTrue);
    expect(under.ratio, closeTo(0.72, 1e-9));
    expect(under.percent, 72);
    expect(under.isOver, isFalse);
  });

  test('без бюджета — доля от всех трат месяца, никогда не «сверх»', () {
    final List<CategoryFill> fills = topCategoryFills(
      spending: <CategorySpending>[_spent(1, 2), _spent(2, 1)],
      monthlyLimits: const <int, int>{3: 100},
      totalExpenseMinor: 3,
    );
    expect(fills[0].hasBudget, isFalse);
    expect(fills[0].percent, 67); // 2 / 3 = 66,7 % → 67
    expect(fills[1].percent, 33);
    expect(fills[0].isOver, isFalse);
  });

  test('трата ровно в лимит — 100 %, но ещё не сверх', () {
    final CategoryFill fill = topCategoryFills(
      spending: <CategorySpending>[_spent(1, 5000)],
      monthlyLimits: const <int, int>{1: 5000},
      totalExpenseMinor: 5000,
    ).single;
    expect(fill.percent, 100);
    expect(fill.isOver, isFalse);
  });

  test('нет трат — пусто', () {
    expect(
      topCategoryFills(
        spending: const <CategorySpending>[],
        monthlyLimits: const <int, int>{1: 5000},
        totalExpenseMinor: 0,
      ),
      isEmpty,
    );
  });
}
