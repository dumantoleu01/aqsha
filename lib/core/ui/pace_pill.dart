import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../money/money.dart';
import '../theme/skin_context.dart';
import '../theme/skin_tokens.dart';

/// «▼ на N ₸ меньше темпа» цветом дохода или «▲ на N ₸ больше темпа»
/// цветом ошибки. Треугольник — значком: глифа «▼» нет во многих шрифтах.
class PacePill extends StatelessWidget {
  const PacePill({super.key, required this.deltaMinor});

  /// Траты минус темп на сегодня.
  final int deltaMinor;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final bool below = deltaMinor <= 0;
    final Color color = below ? skin.income : skin.error;
    final String amount = Money(deltaMinor.abs()).roundedToMajor().format();
    return Container(
      padding: const EdgeInsets.fromLTRB(2, 3, 10, 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            below ? Icons.arrow_drop_down_rounded : Icons.arrow_drop_up_rounded,
            color: color,
            size: 22,
          ),
          Flexible(
            child: Text(
              below ? l.dashPaceBelow(amount) : l.dashPaceAbove(amount),
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
