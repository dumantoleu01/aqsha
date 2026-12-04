import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/device_authenticator.dart';
import '../cubit/app_lock_cubit.dart';
import '../cubit/app_lock_state.dart';
import 'unlock_kind_icon.dart';

/// «Настройки → Безопасность → Блокировка приложения»: включается только
/// после проверки; на телефоне без биометрии и кода — сообщение.
class AppLockTile extends StatelessWidget {
  const AppLockTile({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocConsumer<AppLockCubit, AppLockState>(
      listenWhen: (AppLockState a, AppLockState b) =>
          b.notice != null && a.notice != b.notice,
      listener: (BuildContext context, AppLockState state) {
        final AppLockNotice? notice = state.notice;
        if (notice == null) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(switch (notice) {
              AppLockNotice.unavailable => l.setAppLockUnavailable,
              AppLockNotice.failed => l.setAppLockFailed,
            }),
          ),
        );
        context.read<AppLockCubit>().noticeShown();
      },
      builder: (BuildContext context, AppLockState state) => SwitchListTile(
        secondary: UnlockKindIcon(kind: state.kind),
        title: Text(l.setAppLock),
        subtitle: Text(switch (state.kind) {
          DeviceUnlockKind.faceId => l.setAppLockFaceId,
          DeviceUnlockKind.touchId => l.setAppLockTouchId,
          DeviceUnlockKind.other => l.setAppLockOther,
        }),
        value: state.enabled,
        onChanged: state.authenticating
            ? null
            : (bool on) => context.read<AppLockCubit>().setEnabled(
                on,
                reason: l.lockEnableReason,
              ),
      ),
    );
  }
}
