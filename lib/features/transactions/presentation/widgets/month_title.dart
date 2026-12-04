import 'package:flutter/material.dart';

import '../../../../core/calendar/calendar_month.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../l10n/app_localizations.dart';

/// «Декабрь 2026 ▾» в шапке: тап — выбор месяца.
class MonthTitle extends StatelessWidget {
  const MonthTitle({super.key, required this.month, required this.onTap});

  final CalendarMonth month;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final String lang = Localizations.localeOf(context).languageCode;
    final TextTheme text = Theme.of(context).textTheme;
    return Semantics(
      button: true,
      hint: AppLocalizations.of(context).txMonthPick,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(skin.controlRadius),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: <Widget>[
              Text(
                monthTitle(month.start, lang),
                style: skin.heading(
                  text.titleLarge!.copyWith(
                    color: skin.ink,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Text(
                '${month.year}',
                style: text.titleMedium?.copyWith(
                  color: skin.muted,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Icon(Icons.keyboard_arrow_down_rounded, color: skin.muted),
            ],
          ),
        ),
      ),
    );
  }
}
