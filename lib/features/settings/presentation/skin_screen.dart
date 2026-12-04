import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_skin.dart';
import '../../../core/theme/skin_context.dart';
import '../../../core/theme/skin_cubit.dart';
import '../../../core/ui/enum_labels.dart';
import '../../../l10n/app_localizations.dart';
import 'widgets/skin_preview.dart';

/// «Настройки → Стиль»: четыре стиля с живым превью. Смена — сразу,
/// тема приложения перетекает плавно (`AnimatedTheme` в `MaterialApp`).
class SkinScreen extends StatelessWidget {
  const SkinScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final AppSkin selected = context.watch<SkinCubit>().state;
    final Brightness brightness = Theme.of(context).brightness;
    return Scaffold(
      appBar: AppBar(title: Text(l.setSkin)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: <Widget>[
          for (final AppSkin skin in AppSkin.values)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _SkinOption(
                skin: skin,
                name: skinLabel(l, skin),
                hint: skinHint(l, skin),
                brightness: brightness,
                selected: skin == selected,
                onTap: () {
                  HapticFeedback.selectionClick();
                  context.read<SkinCubit>().setSkin(skin);
                },
              ),
            ),
        ],
      ),
    );
  }
}

/// Карточка стиля: превью, название, подсказка и отметка выбранного.
class _SkinOption extends StatelessWidget {
  const _SkinOption({
    required this.skin,
    required this.name,
    required this.hint,
    required this.brightness,
    required this.selected,
    required this.onTap,
  });

  final AppSkin skin;
  final String name;
  final String hint;
  final Brightness brightness;
  final bool selected;
  final VoidCallback onTap;

  static const double _radius = 20;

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
      child: Material(
        color: context.skin.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radius),
          side: BorderSide(
            color: selected ? scheme.primary : scheme.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                SkinPreview(skin: skin, brightness: brightness),
                const SizedBox(height: 10),
                Row(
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
                      selected
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: selected ? scheme.primary : scheme.outline,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
