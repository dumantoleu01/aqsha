import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../theme/skin_context.dart';
import '../theme/skin_tokens.dart';

/// «◂ 2026 ▸»: соседние годы. [onNext] `null` — дальше нельзя (будущее).
class YearSwitcher extends StatelessWidget {
  const YearSwitcher({
    super.key,
    required this.year,
    required this.onPrevious,
    required this.onNext,
  });

  final int year;
  final VoidCallback onPrevious;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    return Row(
      children: <Widget>[
        IconButton.filledTonal(
          tooltip: l.monthPrevYear,
          onPressed: onPrevious,
          icon: const Icon(Icons.chevron_left_rounded),
        ),
        Expanded(
          child: Text(
            '$year',
            textAlign: TextAlign.center,
            style: skin.display(
              Theme.of(context).textTheme.titleLarge!.copyWith(
                fontWeight: FontWeight.w700,
                color: skin.ink,
              ),
            ),
          ),
        ),
        IconButton.filledTonal(
          tooltip: l.monthNextYear,
          onPressed: onNext,
          icon: const Icon(Icons.chevron_right_rounded),
        ),
      ],
    );
  }
}
