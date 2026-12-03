import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../core/theme/app_motion.dart';
import '../../../l10n/app_localizations.dart';
import '../data/shortcuts_launcher.dart';
import 'cubit/capture_sources_cubit.dart';
import 'widgets/setup_accounts_step.dart';
import 'widgets/setup_action_step.dart';
import 'widgets/setup_intro_steps.dart';
import 'widgets/setup_progress.dart';

/// Мастер «Автозапись» на iPhone: 4 шага настройки автоматизации «Команд».
class IosSetupScreen extends StatefulWidget {
  const IosSetupScreen({super.key});

  static const int stepCount = 4;

  /// Шаги, на которых нужна кнопка «Открыть «Команды»».
  static const Set<int> shortcutsSteps = <int>{1, 2};

  @override
  State<IosSetupScreen> createState() => _IosSetupScreenState();
}

class _IosSetupScreenState extends State<IosSetupScreen> {
  /// Текущий шаг — чисто локальное состояние навигации мастера.
  int _step = 0;

  bool get _isLast => _step == IosSetupScreen.stepCount - 1;

  void _next() {
    if (_isLast) {
      context.pop();
      return;
    }
    setState(() => _step++);
  }

  Future<void> _openShortcuts() async {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    final String failed = AppLocalizations.of(context).wzShortcutsFailed;
    if (await getIt<ShortcutsLauncher>().openAutomation()) return;
    messenger.showSnackBar(SnackBar(content: Text(failed)));
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocProvider<CaptureSourcesCubit>(
      create: (_) => getIt<CaptureSourcesCubit>(),
      child: Scaffold(
        appBar: AppBar(title: Text(l.wzTitle)),
        body: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 0),
              child: SetupProgress(
                step: _step,
                total: IosSetupScreen.stepCount,
              ),
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: AppMotion.of(context, AppMotion.medium),
                switchInCurve: AppMotion.emphasized,
                switchOutCurve: AppMotion.standard,
                child: SingleChildScrollView(
                  key: ValueKey<int>(_step),
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 24),
                  child: _stepBody(
                    l.wzStepOf(_step + 1, IosSetupScreen.stepCount),
                  ),
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: _buttons(l),
      ),
    );
  }

  Widget _stepBody(String label) => switch (_step) {
    0 => SetupIntroStep(stepLabel: label),
    1 => SetupWalletStep(stepLabel: label),
    2 => SetupActionStep(stepLabel: label),
    _ => SetupAccountsStep(stepLabel: label),
  };

  Widget _buttons(AppLocalizations l) {
    final bool shortcuts = IosSetupScreen.shortcutsSteps.contains(_step);
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (shortcuts) ...<Widget>[
              FilledButton.icon(
                onPressed: _openShortcuts,
                icon: const Icon(Icons.layers_outlined),
                label: Text(l.wzOpenShortcuts),
              ),
              const SizedBox(height: 8),
            ],
            Row(
              children: <Widget>[
                if (_step > 0) ...<Widget>[
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => setState(() => _step--),
                      child: Text(l.wzBack),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: shortcuts
                      ? FilledButton.tonal(
                          onPressed: _next,
                          child: Text(l.wzNext),
                        )
                      : FilledButton(
                          onPressed: _next,
                          child: Text(_isLast ? l.wzDone : l.wzNext),
                        ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
