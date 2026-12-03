import '../../categories/domain/category.dart';

/// Подбор категории по ключевым словам в описании операции.
/// Сопоставляет ключ → название категории (рус), затем ищет её в списке.
const Map<String, String> _keywordToCategoryRu = <String, String>{
  'magnum': 'Продукты',
  'small': 'Продукты',
  'galmart': 'Продукты',
  'arbuz': 'Продукты',
  'clever': 'Продукты',
  'wolt': 'Кафе и рестораны',
  'glovo': 'Кафе и рестораны',
  'kfc': 'Кафе и рестораны',
  'burger': 'Кафе и рестораны',
  'coffee': 'Кафе и рестораны',
  'yandex': 'Транспорт',
  'indrive': 'Транспорт',
  'такси': 'Транспорт',
  'taxi': 'Транспорт',
  'bus': 'Транспорт',
  'apteka': 'Здоровье',
  'аптека': 'Здоровье',
  'pharm': 'Здоровье',
  'wildberries': 'Одежда',
  'lc waikiki': 'Одежда',
  'zara': 'Одежда',
  'beeline': 'Связь',
  'tele2': 'Связь',
  'activ': 'Связь',
  'izi': 'Связь',
  'kcell': 'Связь',
  'зарплата': 'Зарплата',
  'salary': 'Зарплата',
};

int? suggestCategoryId(String description, List<Category> categories) {
  final String d = description.toLowerCase();
  for (final MapEntry<String, int> rule in keywordCategoryIds(
    categories,
  ).entries) {
    if (d.contains(rule.key)) return rule.value;
  }
  return null;
}

/// Ключевые слова, чья категория есть среди [categories]: ключ → id
/// (в порядке словаря). Нужны и подсказке, и снимку для iOS.
Map<String, int> keywordCategoryIds(List<Category> categories) {
  final Map<String, int> result = <String, int>{};
  for (final MapEntry<String, String> rule in _keywordToCategoryRu.entries) {
    for (final Category c in categories) {
      if (c.nameRu != rule.value) continue;
      result[rule.key] = c.id;
      break;
    }
  }
  return result;
}
