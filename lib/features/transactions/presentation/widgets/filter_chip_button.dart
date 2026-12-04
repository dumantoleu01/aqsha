import 'package:flutter/material.dart';

import '../../../../core/theme/app_skin.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';

/// Чип фильтра поиска: «Счёт ▾» — фильтр не задан; «Категория: Транспорт ✕»
/// — задан (✕ — убрать). У «Pop» включённый чип залит акцентом.
class FilterChipButton extends StatelessWidget {
  const FilterChipButton({
    super.key,
    required this.label,
    required this.active,
    required this.onTap,
    required this.onClear,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final bool solid = active && skin.skin == AppSkin.pop;
    final Color ink = solid
        ? skin.onAccent
        : (active ? skin.onAccentContainer : skin.ink);
    final Color fill = solid
        ? skin.accent
        : (active ? skin.accentContainer : skin.surface);
    final Color border = active
        ? skin.accent.withValues(alpha: solid ? 0 : 0.45)
        : skin.line;
    return Material(
      color: fill,
      shape: StadiumBorder(side: BorderSide(color: border)),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 6, 8, 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 4,
            children: <Widget>[
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: ink,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (active)
                Tooltip(
                  message: AppLocalizations.of(context).filterClear,
                  child: InkResponse(
                    onTap: onClear,
                    radius: 16,
                    child: Icon(Icons.close_rounded, size: 16, color: ink),
                  ),
                )
              else
                Icon(Icons.expand_more_rounded, size: 18, color: skin.muted),
            ],
          ),
        ),
      ),
    );
  }
}
