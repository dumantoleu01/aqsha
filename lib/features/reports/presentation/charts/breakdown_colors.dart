import 'package:flutter/material.dart';

import '../../../../core/theme/skin_tokens.dart';
import '../../../dashboard/domain/category_spending.dart';
import '../../domain/category_breakdown.dart';

/// Цвет категории в стиле; без категории — приглушённый.
Color spendingColor(SkinTokens skin, CategorySpending c) =>
    skin.categoryColor(c.colorValue, fallback: skin.muted);

/// Цвет доли пончика: категория — её цвет, «Другое» — цвет разделителей.
Color sliceColor(SkinTokens skin, BreakdownSlice slice) {
  final CategorySpending? c = slice.category;
  return c == null
      ? Color.lerp(skin.line, skin.muted, 0.35)!
      : spendingColor(skin, c);
}
