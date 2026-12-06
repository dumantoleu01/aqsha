import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_skin.dart';
import '../../../core/theme/skin_cubit.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../../core/ui/enum_labels.dart';
import '../../../l10n/app_localizations.dart';
import 'widgets/live_effects_switch.dart';
import 'widgets/skin_option.dart';
import 'widgets/theme_mode_switch.dart';

/// «Настройки → Стиль»: тема (светлая / тёмная / системная), «Живые
/// эффекты», обычные стили и раздел «Праздничные». У стиля — светлый и
/// тёмный вариант рядом (у всегда тёмного — один). Смена — сразу, тема
/// приложения перетекает плавно (`AnimatedTheme` в `MaterialApp`).
class SkinScreen extends StatelessWidget {
  const SkinScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final AppSkin selected = context.watch<SkinCubit>().state;
    final Brightness active = Theme.of(context).brightness;
    Widget option(AppSkin skin) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SkinOption(
        skin: skin,
        name: skinLabel(l, skin),
        hint: skinHint(l, skin),
        selected: skin == selected,
        activeBrightness: active,
        onPickSkin: () => _pick(context, skin),
        onPickVariant: (Brightness b) => _pick(context, skin, b),
      ),
    );
    return Scaffold(
      appBar: AppBar(title: Text(l.setSkin)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: <Widget>[
          const ThemeModeSwitch(),
          const LiveEffectsSwitch(),
          const SizedBox(height: 16),
          for (final AppSkin skin in AppSkin.values)
            if (!skin.isFestive) option(skin),
          _SectionTitle(l.skinFestive),
          for (final AppSkin skin in AppSkin.values)
            if (skin.isFestive) option(skin),
        ],
      ),
    );
  }

  /// Стиль — всегда; тема — только если выбран конкретный вариант.
  static void _pick(BuildContext context, AppSkin skin, [Brightness? variant]) {
    HapticFeedback.selectionClick();
    context.read<SkinCubit>().setSkin(skin);
    if (variant == null) return;
    context.read<ThemeCubit>().setMode(
      variant == Brightness.dark ? ThemeMode.dark : ThemeMode.light,
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 10),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w800,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
