import 'category_brands.dart';
import 'category_words.dart';

/// Правило словаря: категория (русское имя) и слова, по которым её узнать
/// в описании операции.
///
/// Слово совпадает с целым словом описания; «*» в конце — с началом слова
/// («аптек*» — «Аптека», «аптеки»); фраза — слова подряд («yandex eda» —
/// «YANDEX.EDA»). Слова — в нижнем регистре, только буквы, цифры и пробелы:
/// описание приводится к тому же виду (`MerchantKey.normalize`).
final class CategoryRule {
  const CategoryRule(this.categoryRu, this.words);

  final String categoryRu;
  final List<String> words;
}

/// Словарь по порядку, первое совпадение решает: бренды и точные фразы
/// («YANDEX.EDA» — кафе, хотя «yandex» — такси), общие слова (самые общие —
/// «магазин», «shop» — последними), слова перевода.
const List<CategoryRule> categoryRules = <CategoryRule>[
  ...brandRules,
  ...wordRules,
  transferRule,
];
