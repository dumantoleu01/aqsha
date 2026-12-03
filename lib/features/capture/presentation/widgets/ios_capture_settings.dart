import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/ui/pill_label.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/capture_settings.dart';
import '../cubit/capture_settings_cubit.dart';

/// Настройки окошка на iOS: «Записано» и режим (переключатель для Фазы 0).
/// Нужен [CaptureSettingsCubit] выше по дереву.
class IosCaptureSettings extends StatelessWidget {
  const IosCaptureSettings({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final CaptureSettingsCubit cubit = context.read<CaptureSettingsCubit>();
    final CaptureSettings settings = context
        .watch<CaptureSettingsCubit>()
        .state;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SwitchListTile(
          title: Text(l.acShowRecorded),
          subtitle: Text(l.acShowRecordedHint),
          value: settings.showRecordedToast,
          onChanged: cubit.setShowRecordedToast,
        ),
        ListTile(
          title: Text(l.acPopupMode),
          trailing: PillLabel(
            text: l.acPopupModeTest,
            background: Theme.of(context).colorScheme.tertiaryContainer,
            foreground: Theme.of(context).colorScheme.onTertiaryContainer,
          ),
        ),
        RadioGroup<CapturePopupMode>(
          groupValue: settings.popupMode,
          onChanged: (CapturePopupMode? mode) {
            if (mode != null) cubit.setPopupMode(mode);
          },
          child: Column(
            children: <Widget>[
              for (final CapturePopupMode mode in CapturePopupMode.values)
                RadioListTile<CapturePopupMode>(
                  value: mode,
                  title: Text(_label(l, mode)),
                ),
            ],
          ),
        ),
      ],
    );
  }

  static String _label(AppLocalizations l, CapturePopupMode mode) =>
      switch (mode) {
        CapturePopupMode.snippet => l.acPopupSnippet,
        CapturePopupMode.choice => l.acPopupChoice,
        CapturePopupMode.none => l.acPopupNone,
      };
}
