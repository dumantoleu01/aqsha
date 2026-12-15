import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/locale/locale_cubit.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_skin.dart';
import '../../../core/theme/skin_cubit.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../../core/ui/enum_labels.dart';
import '../../../core/ui/form_rows.dart';
import '../../../l10n/app_localizations.dart';
import '../../app_lock/presentation/widgets/app_lock_tile.dart';
import '../../data_reset/presentation/widgets/reset_data_tile.dart';
import '../../feedback/presentation/widgets/feedback_tile.dart';
import '../../payments/presentation/widgets/payday_tile.dart';
import '../../tester_notes/presentation/widgets/tester_notes_tile.dart';
import 'widgets/credits_tile.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  String _languageName(AppLocalizations l, Locale? locale) =>
      switch (locale?.languageCode) {
        'kk' => l.langKazakh,
        'ru' => l.langRussian,
        _ => l.langSystem,
      };

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final Locale? current = context.watch<LocaleCubit>().state;
    final ThemeMode themeMode = context.watch<ThemeCubit>().state;
    final AppSkin skin = context.watch<SkinCubit>().state;
    return Scaffold(
      appBar: AppBar(title: Text(l.navSettings)),
      body: ListView(
        // Снизу — место под «+» нижней панели.
        padding: const EdgeInsets.only(bottom: 40),
        children: <Widget>[
          const TesterNotesTile(),
          ListTile(
            leading: const Icon(Icons.account_balance_wallet_outlined),
            title: Text(l.accTitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/settings/accounts'),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.category_outlined),
            title: Text(l.catTitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/settings/categories'),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.event_repeat_outlined),
            title: Text(l.paySettingsTitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.payments),
          ),
          const Divider(height: 1),
          const PaydayTile(),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.upload_file_outlined),
            title: Text(l.impTitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/settings/import'),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.notifications_active_outlined),
            title: Text(l.acTitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/settings/capture'),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.language_outlined),
            title: Text(l.setLanguage),
            subtitle: Text(_languageName(l, current)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _pickLanguage(context, l, current),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.palette_outlined),
            title: Text(l.setSkin),
            subtitle: Text(skinLabel(l, skin)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/settings/skin'),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.brightness_6_outlined),
            title: Text(l.setTheme),
            subtitle: Text(_themeName(l, themeMode)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _pickTheme(context, l, themeMode),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.import_export_rounded),
            title: Text(l.setData),
            subtitle: Text(l.setDataHint),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.data),
          ),
          const Divider(height: 1),
          const FeedbackTile(),
          _SectionLabel(l.setSecurity),
          const AppLockTile(),
          const Divider(height: 1),
          const CreditsTile(),
          _SectionLabel(l.setReset),
          const ResetDataTile(),
        ],
      ),
    );
  }

  String _themeName(AppLocalizations l, ThemeMode mode) => switch (mode) {
        ThemeMode.light => l.themeLight,
        ThemeMode.dark => l.themeDark,
        ThemeMode.system => l.themeSystem,
      };

  Future<void> _pickTheme(
      BuildContext context, AppLocalizations l, ThemeMode current) async {
    final ThemeCubit cubit = context.read<ThemeCubit>();
    await showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext ctx) {
        return SafeArea(
          child: RadioGroup<ThemeMode>(
            groupValue: current,
            onChanged: (ThemeMode? v) {
              if (v == null) return;
              cubit.setMode(v);
              Navigator.pop(ctx);
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                RadioListTile<ThemeMode>(
                    value: ThemeMode.system, title: Text(l.themeSystem)),
                RadioListTile<ThemeMode>(
                    value: ThemeMode.light, title: Text(l.themeLight)),
                RadioListTile<ThemeMode>(
                    value: ThemeMode.dark, title: Text(l.themeDark)),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _pickLanguage(
      BuildContext context, AppLocalizations l, Locale? current) async {
    final LocaleCubit cubit = context.read<LocaleCubit>();
    final String selected = current?.languageCode ?? 'system';
    await showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext ctx) {
        return SafeArea(
          child: RadioGroup<String>(
            groupValue: selected,
            onChanged: (String? v) {
              if (v == null) return;
              cubit.setLocale(v == 'system' ? null : Locale(v));
              Navigator.pop(ctx);
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                RadioListTile<String>(
                    value: 'kk', title: Text(l.langKazakh)),
                RadioListTile<String>(
                    value: 'ru', title: Text(l.langRussian)),
                RadioListTile<String>(
                    value: 'system', title: Text(l.langSystem)),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Подпись раздела настроек: мелко, заглавными, приглушённо.
class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12),
    child: FormSectionLabel(text),
  );
}
