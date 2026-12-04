import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../core/theme/app_skin.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../l10n/app_localizations.dart';
import 'skin_preview.dart';

/// Карточка стиля: светлый и тёмный варианты рядом, название и подсказка.
/// Нажатие на вариант выбирает стиль вместе с темой, на название — только
/// стиль (тема остаётся прежней, в том числе «Системная»).
class SkinOption extends StatelessWidget {
  const SkinOption({
    super.key,
    required this.skin,
    required this.name,
    required this.hint,
    required this.selected,
    required this.activeBrightness,
    required this.onPickSkin,
    required this.onPickVariant,
  });

  final AppSkin skin;
  final String name;
  final String hint;
  final bool selected;

  /// Яркость, в которой сейчас работает приложение.
  final Brightness activeBrightness;
  final VoidCallback onPickSkin;
  final ValueChanged<Brightness> onPickVariant;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Material(
      color: context.skin.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: selected ? scheme.primary : scheme.outlineVariant,
          width: selected ? 2 : 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              children: <Widget>[
                for (final Brightness b in <Brightness>[
                  Brightness.light,
                  Brightness.dark,
                ]) ...<Widget>[
                  if (b == Brightness.dark) const SizedBox(width: 8),
                  Expanded(
                    child: _VariantTile(
                      skin: skin,
                      name: name,
                      brightness: b,
                      active: selected && activeBrightness == b,
                      onTap: () => onPickVariant(b),
                    ),
                  ),
                ],
              ],
            ),
            _NameRow(
              name: name,
              hint: hint,
              selected: selected,
              onTap: onPickSkin,
            ),
          ],
        ),
      ),
    );
  }
}

/// Превью одного варианта (светлого или тёмного) с подписью.
class _VariantTile extends StatelessWidget {
  const _VariantTile({
    required this.skin,
    required this.name,
    required this.brightness,
    required this.active,
    required this.onTap,
  });

  final AppSkin skin;
  final String name;
  final Brightness brightness;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool light = brightness == Brightness.light;
    final String caption = light ? l.themeLight : l.themeDark;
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
class _NameRow extends StatelessWidget {
  const _NameRow({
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
