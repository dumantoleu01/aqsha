import 'package:freezed_annotation/freezed_annotation.dart';

part 'merchant_rule.freezed.dart';

/// Запомненное место: ключ продавца → категория.
@freezed
abstract class MerchantRule with _$MerchantRule {
  const factory MerchantRule({
    required int id,
    required String key,
    required int categoryId,
    @Default(0) int hits,
    required DateTime updatedAt,
  }) = _MerchantRule;
}
