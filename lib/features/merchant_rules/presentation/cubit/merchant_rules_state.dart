import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../categories/domain/category.dart';
import '../../domain/merchant_rule.dart';

part 'merchant_rules_state.freezed.dart';

@freezed
sealed class MerchantRulesState with _$MerchantRulesState {
  const factory MerchantRulesState.loading() = MerchantRulesLoading;

  const factory MerchantRulesState.loaded({
    /// Правила под текущий поиск, свежие сверху.
    required List<MerchantRule> rules,

    /// Активные категории по id.
    required Map<int, Category> categories,
    @Default('') String query,

    /// Правила, появившиеся, пока экран открыт, — с подсветкой.
    @Default(<int>{}) Set<int> fresh,
  }) = MerchantRulesLoaded;
}
