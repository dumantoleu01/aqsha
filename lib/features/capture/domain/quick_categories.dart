import '../../categories/domain/category.dart';
import '../../categories/domain/category_usage.dart';

/// Категории для быстрых чипов карточки «Новых оплат».
///
/// Порядок: подсказанная → выбранная через «Ещё» → самые частые по [usage]
/// (при равенстве — исходный порядок [categories]). Не больше [limit].
/// [categories] — уже отфильтрованные по типу операции.
List<int> quickCategoryIds({
  required List<Category> categories,
  required Map<int, int> usage,
  int? suggestedId,
  int? selectedId,
  int limit = 3,
}) {
  final List<int> ids = categories.map((Category c) => c.id).toList();
  final List<int> result = <int>[
    for (final int? id in <int?>[suggestedId, selectedId])
      if (id != null && ids.contains(id)) id,
  ];
  for (final Category c in orderByUsage(categories, usage)) {
    final int id = c.id;
    if (result.length >= limit) break;
    if (!result.contains(id)) result.add(id);
  }
  return result.take(limit).toList();
}
