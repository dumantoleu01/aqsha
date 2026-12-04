import 'category.dart';

/// За какой период считается, как часто выбирают категорию.
const Duration categoryUsageWindow = Duration(days: 90);

/// [categories] по убыванию частоты [usage] (id → число операций); при
/// равенстве — в исходном порядке.
List<Category> orderByUsage(List<Category> categories, Map<int, int> usage) {
  final List<(int, Category)> indexed = categories.indexed.toList()
    ..sort(((int, Category) a, (int, Category) b) {
      final int byCount = (usage[b.$2.id] ?? 0).compareTo(usage[a.$2.id] ?? 0);
      return byCount != 0 ? byCount : a.$1.compareTo(b.$1);
    });
  return <Category>[for (final (int _, Category c) in indexed) c];
}
