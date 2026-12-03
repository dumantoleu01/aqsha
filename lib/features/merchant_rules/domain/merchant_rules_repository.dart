import 'merchant_rule.dart';

/// Правила «место → категория» (ключ — `MerchantKey.normalize`).
abstract interface class MerchantRulesRepository {
  /// Все правила, свежие сверху.
  Stream<List<MerchantRule>> watchRules();

  /// Категория по ключу целиком; `null`, если правила нет.
  Future<int?> findCategoryId(String key);

  /// Создаёт правило или обновляет категорию существующего, `hits++`.
  Future<void> remember({required String key, required int categoryId});

  /// Правка пользователем в «Моих местах»: новая категория, `hits` прежний.
  Future<void> changeCategory(int id, int categoryId);

  Future<void> deleteRule(int id);
}
