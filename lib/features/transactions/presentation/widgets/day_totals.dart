import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';

/// Итог дня: доход (если был) — зелёным и мельче, расходы — крупно
/// цифрами стиля. День только с переводами — пусто.
class DayTotals extends StatelessWidget {
  const DayTotals({
    super.key,
    required this.expenseMinor,
    required this.incomeMinor,
  });

  final int expenseMinor;
  final int incomeMinor;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      spacing: 8,
      children: <Widget>[
        if (incomeMinor > 0)
          Text(
            Money(incomeMinor).formatSigned(),
            style: skin.amount(
              text.labelLarge!.copyWith(
                color: skin.income,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        if (expenseMinor > 0)
          Text(
            Money(-expenseMinor).formatSigned(),
            style: skin.display(
              text.titleMedium!.copyWith(
                color: skin.ink,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
      ],
    );
  }
}
