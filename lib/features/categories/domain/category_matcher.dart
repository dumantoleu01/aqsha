import '../../../core/enums.dart';
import '../../merchant_rules/domain/merchant_key.dart';
import 'category.dart';
import 'category_rules.dart';
import 'category_words.dart';

/// Категория операции по описанию: сначала место из «Моих мест» ([places]:
/// ключ продавца `MerchantKey.normalize` целиком → id), потом имя с
/// инициалом («Айгүл Б.») — перевод, дальше словарь [categoryRules] по
/// порядку. Категория места — среди [categories] того же [type], не в
/// архиве; правила — так же, по русскому имени без учёта регистра. Нет
/// такой — дальше по списку. Ничего не подошло — `null`.
int? suggestCategoryId(
  String description,
  EntryType type,
  List<Category> categories, {
  Map<String, int> places = const <String, int>{},
}) {
  final int? place = places[MerchantKey.normalize(description)];
  if (place != null && _isActive(place, type, categories)) return place;
  final String text = ' ${_normalize(description)} ';
  if (_isPersonName(description.trim())) {
    final int? id = _categoryId(transferRule.categoryRu, type, categories);
    if (id != null) return id;
  }
  for (final _Compiled rule in _dictionary) {
    if (!rule.needles.any(text.contains)) continue;
    final int? id = _categoryId(rule.categoryRu, type, categories);
    if (id != null) return id;
  }
  return null;
}

/// Слова словаря с категорией среди [categories] — для окошка автозаписи на
/// iPhone: ключ — слово («*» в конце — любое окончание), значение — id; по
/// порядку словаря. Категория — первая с тем же именем (не в архиве).
Map<String, int> keywordCategoryIds(List<Category> categories) {
  final Map<String, int> result = <String, int>{};
  for (final CategoryRule rule in categoryRules) {
    final Category? c = _byName(rule.categoryRu, categories).firstOrNull;
    if (c == null) continue;
    for (final String word in rule.words) {
      result.putIfAbsent(word, () => c.id);
    }
  }
  return result;
}

/// Правило, готовое к поиску в тексте с пробелами по краям: слово целиком —
/// « oil », начало слова — « аптек».
final class _Compiled {
  _Compiled(CategoryRule rule)
    : categoryRu = rule.categoryRu,
      needles = <String>[for (final String w in rule.words) _needle(w)];

  final String categoryRu;
  final List<String> needles;

  static String _needle(String word) =>
      word.endsWith('*') ? ' ${word.substring(0, word.length - 1)}' : ' $word ';
}

final List<_Compiled> _dictionary = <_Compiled>[
  for (final CategoryRule r in categoryRules) _Compiled(r),
];

/// Нижний регистр; латинская «ə» (так пишет PDF Kaspi) — казахская «ә»,
/// «ё» — «е»; всё, что не буква и не цифра, — пробел.
String _normalize(String s) => MerchantKey.normalize(
  s.toLowerCase().replaceAll('ə', 'ә').replaceAll('ё', 'е'),
);

/// «Айгүл Б.», «Анна-Мария К.», «Нұрлан Ə.»: имя (одно или два слова) и
/// инициал с точкой. «ИП Ахметов А.», «TOO Arman K.» — не люди.
final RegExp _personName = RegExp(
  r'^(?!(?:ИП|IP|ТОО|TOO|АО|AO|LLP)\s)\p{Lu}\p{L}+(?:[ -]\p{Lu}\p{L}+)? '
  r'\p{Lu}\.$',
  unicode: true,
);

bool _isPersonName(String s) => _personName.hasMatch(s);

bool _isActive(int id, EntryType type, List<Category> categories) => categories
    .any((Category c) => c.id == id && c.type == type && !c.isArchived);

int? _categoryId(String nameRu, EntryType type, List<Category> categories) {
  for (final Category c in _byName(nameRu, categories)) {
    if (c.type == type) return c.id;
  }
  return null;
}

Iterable<Category> _byName(String nameRu, List<Category> categories) {
  final String name = nameRu.toLowerCase();
  return categories.where(
    (Category c) => !c.isArchived && c.nameRu.toLowerCase() == name,
  );
}
