import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../l10n/app_localizations.dart';
import 'cubit/app_lock_cubit.dart';
import 'cubit/app_lock_state.dart';
import 'widgets/lock_screen.dart';
import 'widgets/privacy_cover.dart';

/// Блокировка поверх всего приложения (над роутером, из `builder`
/// `MaterialApp.router`). Под экраном блокировки роутер живёт как обычно:
/// тап по напоминанию открывает «Платежи» под ним, и после проверки
/// человек сразу видит нужный экран.
class AppLockGate extends StatefulWidget {
  const AppLockGate({super.key, required this.child});

  final Widget child;

  @override
  State<AppLockGate> createState() => _AppLockGateState();
}

class _AppLockGateState extends State<AppLockGate> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    final AppLockCubit cubit = context.read<AppLockCubit>();
    _lifecycle = AppLifecycleListener(onStateChange: cubit.lifecycleChanged);
    // Холодный запуск с блокировкой — проверка сразу.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && cubit.state.locked) _prompt();
    });
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _prompt() => context.read<AppLockCubit>().unlock(
    AppLocalizations.of(context).lockReason,
  );

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppLockCubit, AppLockState>(
      listenWhen: (AppLockState a, AppLockState b) =>
          a.prompt != b.prompt || (!a.locked && b.locked),
      listener: (BuildContext context, AppLockState state) {
        // Клавиатура не должна остаться поверх экрана блокировки.
        FocusManager.instance.primaryFocus?.unfocus();
        if (state.locked) _prompt();
      },
      builder: (BuildContext context, AppLockState state) => Stack(
        children: <Widget>[
          ExcludeSemantics(excluding: state.locked, child: widget.child),
          if (state.locked)
            Positioned.fill(
              child: LockScreen(
                kind: state.kind,
                authenticating: state.authenticating,
                onUnlock: _prompt,
              ),
            )
          else if (state.obscured)
            const Positioned.fill(child: PrivacyCover()),
        ],
      ),
    );
  }
}
