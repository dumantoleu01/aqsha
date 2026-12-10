import 'package:injectable/injectable.dart';

import '../../../core/enums.dart';
import '../../categories/domain/categories_repository.dart';
import '../../categories/domain/category.dart';
import '../../categories/domain/category_matcher.dart';
import '../../import/domain/parsed_entry.dart';
import '../../merchant_rules/domain/merchant_rules_repository.dart';
import 'captured_payment.dart';

/// Итог выбора категории для автозаписи.
final class CategoryDecision {
  const CategoryDecision({this.categoryId, required this.isDecided});

  final int? categoryId;

  /// `true` — категорию выбрал пользователь или правило (можно подтверждать);
  /// `false` — это только подсказка для черновика.
  final bool isDecided;
}

/// Категория: из файла → правило по ключу продавца → подсказка
/// (правило / `category_matcher`) для черновика.
@lazySingleton
class CaptureCategoryResolver {
  CaptureCategoryResolver(this._categories, this._rules);

  final CategoriesRepository _categories;
  final MerchantRulesRepository _rules;

  Future<CategoryDecision> decide({
    required CapturedPayment payment,
    required ParsedEntry entry,
    required String merchantKey,
    required bool confirmByRule,
  }) async {
    final List<Category> active = await _categories
        .watchCategories(type: entry.type)
        .first;
    final int? chosen = _valid(payment.categoryId, active);
    if (chosen != null) {
      return CategoryDecision(categoryId: chosen, isDecided: true);
    }

    final int? byRule = merchantKey.isEmpty
        ? null
        : _valid(await _rules.findCategoryId(merchantKey), active);
    if (byRule != null && confirmByRule) {
      return CategoryDecision(categoryId: byRule, isDecided: true);
    }
    return CategoryDecision(
      categoryId:
          byRule ?? suggestCategoryId(entry.description, entry.type, active),
      isDecided: false,
    );
  }

  /// Категория из файла, если она существует, активна и подходит по типу.
  Future<int?> chosenByUser(CapturedPayment payment, EntryType type) async {
    if (payment.categoryId == null) return null;
    final List<Category> active = await _categories
        .watchCategories(type: type)
        .first;
    return _valid(payment.categoryId, active);
  }

  int? _valid(int? id, List<Category> active) =>
      active.any((Category c) => c.id == id) ? id : null;
}
