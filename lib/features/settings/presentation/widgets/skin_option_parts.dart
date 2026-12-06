import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../core/theme/app_skin.dart';
import '../../../../l10n/app_localizations.dart';
import 'skin_preview.dart';

/// Превью одного варианта (светлого или тёмного) с подписью.
class SkinVariantTile extends StatelessWidget {
  const SkinVariantTile({
    super.key,
    required this.skin,
    required this.name,
    required this.brightness,
    required this.active,
    required this.onTap,
    this.only = false,
  });

  final AppSkin skin;
  final String name;
  final Brightness brightness;
  final bool active;
  final VoidCallback onTap;

  /// Единственный вариант стиля (всегда тёмный): подпись «Только тёмная».
  final bool only;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool light = brightness == Brightness.light;
    final String caption = only
        ? l.skinDarkOnly
        : (light ? l.themeLight : l.themeDark);
    final Color tone = active ? scheme.primary : scheme.onSurfaceVariant;
    return Semantics(
      key: ValueKey<String>('skin-variant-${skin.name}-${brightness.name}'),
      button: true,
      selected: active,
      inMutuallyExclusiveGroup: true,
      label: '$name · $caption',
      onTap: onTap,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          children: <Widget>[
            AnimatedContainer(
              duration: AppMotion.of(context, AppMotion.short),
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: active ? scheme.primary : Colors.transparent,
                  width: 2,
                ),
              ),
              child: SkinPreview(
                skin: skin,
                brightness: brightness,
                compact: true,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(
                  light ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                  size: 14,
                  color: tone,
                ),
                const SizedBox(width: 4),
                Text(
                  caption,
                  style: Theme.of(
                    context,
                  ).textTheme.labelSmall?.copyWith(color: tone),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Название, подсказка и отметка выбранного стиля.
class SkinNameRow extends StatelessWidget {
  const SkinNameRow({
    super.key,
    required this.name,
    required this.hint,
    required this.selected,
    required this.onTap,
  });

  final String name;
  final String hint;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      label: '$name. $hint',
      onTap: onTap,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(4, 8, 4, 2),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      name,
                      style: text.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      hint,
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Icon(
                selected ? Icons.check_circle : Icons.radio_button_unchecked,
                color: selected ? scheme.primary : scheme.outline,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
