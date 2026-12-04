import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../categories/domain/category.dart';
import '../../../categories/presentation/widgets/category_avatar.dart';
import '../../domain/recurring_payment.dart';
import '../payment_labels.dart';

/// Значок платежа: значок и цвет категории, без неё — значок вида
/// акцентом.
class PaymentAvatar extends StatelessWidget {
  const PaymentAvatar({
    super.key,
    required this.payment,
    required this.category,
    this.size = 36,
  });

  final RecurringPayment payment;
  final Category? category;
  final double size;

  @override
  Widget build(BuildContext context) {
    final Category? c = category;
    return CategoryAvatar(
      iconCodePoint: c?.iconCodePoint,
      colorValue: c?.colorValue,
      icon: c == null ? paymentKindIcon(payment.kind) : null,
      fallback: context.skin.accent,
      size: size,
      iconSize: size * 0.55,
    );
  }
}
