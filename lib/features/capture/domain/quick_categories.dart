import '../../categories/domain/category.dart';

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
  // `sort` нестабилен — при равном usage сравниваем исходные позиции.
  final List<int> byUsage = List<int>.of(ids)
    ..sort((int a, int b) {
      final int byCount = (usage[b] ?? 0).compareTo(usage[a] ?? 0);
      return byCount != 0 ? byCount : ids.indexOf(a).compareTo(ids.indexOf(b));
    });
  for (final int id in byUsage) {
    if (result.length >= limit) break;
    if (!result.contains(id)) result.add(id);
  }
  return result.take(limit).toList();
}
