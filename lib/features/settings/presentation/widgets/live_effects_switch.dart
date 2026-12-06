import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/scene/live_effects_cubit.dart';
import '../../../../l10n/app_localizations.dart';

/// «Живые эффекты»: снег, искры и экран «Записано». Без [LiveEffectsCubit]
/// в дереве — не показывается.
class LiveEffectsSwitch extends StatelessWidget {
  const LiveEffectsSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final LiveEffectsCubit? cubit = context.watch<LiveEffectsCubit?>();
    if (cubit == null) return const SizedBox.shrink();
    final AppLocalizations l = AppLocalizations.of(context);
    return SwitchListTile(
      key: const ValueKey<String>('live-effects'),
      contentPadding: EdgeInsets.zero,
      secondary: const Icon(Icons.auto_awesome_outlined),
      title: Text(l.liveEffects),
      subtitle: Text(l.liveEffectsHint),
      value: cubit.state,
      onChanged: cubit.setEnabled,
    );
  }
}
