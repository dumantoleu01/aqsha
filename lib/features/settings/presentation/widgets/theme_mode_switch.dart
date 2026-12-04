import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/theme_cubit.dart';
import '../../../../l10n/app_localizations.dart';

/// Светлая / тёмная / системная — та же настройка, что «Настройки →
/// Тема», только прямо на экране стиля, чтобы светлые варианты было видно.
class ThemeModeSwitch extends StatelessWidget {
  const ThemeModeSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final ThemeMode mode = context.watch<ThemeCubit>().state;
    return SizedBox(
      width: double.infinity,
      child: SegmentedButton<ThemeMode>(
        showSelectedIcon: false,
        segments: <ButtonSegment<ThemeMode>>[
          _segment(ThemeMode.light, l.themeLight),
          _segment(ThemeMode.dark, l.themeDark),
          _segment(ThemeMode.system, l.themeSystem),
        ],
        selected: <ThemeMode>{mode},
        onSelectionChanged: (Set<ThemeMode> picked) =>
            context.read<ThemeCubit>().setMode(picked.first),
      ),
    );
  }

  static ButtonSegment<ThemeMode> _segment(ThemeMode mode, String label) =>
      ButtonSegment<ThemeMode>(
        value: mode,
        label: Text(
          label,
          key: ValueKey<String>('theme-mode-${mode.name}'),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      );
}
