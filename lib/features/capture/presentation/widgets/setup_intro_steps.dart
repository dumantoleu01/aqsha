import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import 'setup_step_parts.dart';
import 'shortcuts_mock.dart';

/// Шаг 1: зачем и что понадобится.
class SetupIntroStep extends StatelessWidget {
  const SetupIntroStep({super.key, required this.stepLabel});

  final String stepLabel;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SetupStepHeader(
          stepLabel: stepLabel,
          title: l.wzWhyTitle,
          body: l.wzWhyBody,
        ),
        const SizedBox(height: 20),
        Text(
          l.wzNeedTitle,
          style: Theme.of(
            context,
          ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        SetupBullet(icon: Icons.phone_iphone, text: l.wzNeedIos),
        SetupBullet(icon: Icons.credit_card, text: l.wzNeedCard),
        SetupBullet(icon: Icons.timer_outlined, text: l.wzNeedTime),
        const SizedBox(height: 12),
        SetupNote(icon: Icons.info_outline, child: Text(l.wzNeedNote)),
      ],
    );
  }
}

/// Шаг 2: автоматизация «Кошелёк» — мини-копия «Команд» и путь по шагам.
class SetupWalletStep extends StatelessWidget {
  const SetupWalletStep({super.key, required this.stepLabel});

  final String stepLabel;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final List<String> path = <String>[
      l.wzPathAutomation,
      l.wzPathWallet,
      l.wzPathCards,
      l.wzPathRunNow,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SetupStepHeader(
          stepLabel: stepLabel,
          title: l.wzWalletTitle,
          body: l.wzWalletBody,
        ),
        const SizedBox(height: 16),
        const ShortcutsMock(),
        const SizedBox(height: 16),
        for (int i = 0; i < path.length; i++)
          SetupPathStep(number: i + 1, text: path[i]),
      ],
    );
  }
}
