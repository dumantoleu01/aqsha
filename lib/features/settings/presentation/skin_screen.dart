import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_skin.dart';
import '../../../core/theme/skin_cubit.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../../core/ui/enum_labels.dart';
import '../../../l10n/app_localizations.dart';
import 'widgets/skin_option.dart';
import 'widgets/theme_mode_switch.dart';

/// «Настройки → Стиль»: тема (светлая / тёмная / системная) и четыре
/// стиля, у каждого — светлый и тёмный вариант рядом. Смена — сразу,
/// тема приложения перетекает плавно (`AnimatedTheme` в `MaterialApp`).
class SkinScreen extends StatelessWidget {
  const SkinScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final AppSkin selected = context.watch<SkinCubit>().state;
    final Brightness active = Theme.of(context).brightness;
    return Scaffold(
      appBar: AppBar(title: Text(l.setSkin)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: <Widget>[
          const ThemeModeSwitch(),
          const SizedBox(height: 16),
          for (final AppSkin skin in AppSkin.values)
            Padding(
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
            ),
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
