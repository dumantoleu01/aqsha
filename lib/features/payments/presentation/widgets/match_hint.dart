import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/payment_match.dart';

/// «Нашли трату BEELINE · 9 дек. [Это она]» — подсказка связать платёж с
/// уже записанной тратой; сама ничего не отмечает.
class MatchHint extends StatelessWidget {
  const MatchHint({super.key, required this.match, required this.onConfirm});

  final PaymentMatch match;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final String lang = Localizations.localeOf(context).languageCode;
    final TextTheme text = Theme.of(context).textTheme;
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.fromLTRB(10, 4, 4, 4),
      decoration: BoxDecoration(
        color: skin.surface2,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: <Widget>[
          Icon(Icons.link_rounded, size: 16, color: skin.accent),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              l.payMatch(
                match.transaction.title(lang),
                shortDayMonth(match.transaction.date, lang),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: text.labelMedium?.copyWith(color: skin.ink),
            ),
          ),
          FilledButton(
            onPressed: onConfirm,
            style: FilledButton.styleFrom(
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              minimumSize: const Size(0, 30),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(l.payMatchConfirm),
          ),
        ],
      ),
    );
  }
}
