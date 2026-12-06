import 'package:flutter/material.dart';

import '../../../../core/theme/app_skin.dart';
import '../../../../core/theme/skin_context.dart';
import 'skin_option_parts.dart';

/// Карточка стиля: светлый и тёмный варианты рядом (у всегда тёмного стиля
/// — один), название и подсказка. Нажатие на вариант выбирает стиль вместе
/// с темой, на название или единственный вариант — только стиль (тема
/// остаётся прежней, в том числе «Системная»).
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
    final Brightness? fixed = skin.fixedBrightness;
    final List<Brightness> variants = fixed == null
        ? const <Brightness>[Brightness.light, Brightness.dark]
        : <Brightness>[fixed];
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
                for (final Brightness b in variants) ...<Widget>[
                  if (b != variants.first) const SizedBox(width: 8),
                  Expanded(
                    child: SkinVariantTile(
                      skin: skin,
                      name: name,
                      brightness: b,
                      only: fixed != null,
                      active:
                          selected && (fixed != null || activeBrightness == b),
                      onTap: fixed != null
                          ? onPickSkin
                          : () => onPickVariant(b),
                    ),
                  ),
                ],
              ],
            ),
            SkinNameRow(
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
