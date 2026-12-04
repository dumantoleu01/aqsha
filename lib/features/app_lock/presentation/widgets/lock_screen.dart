import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/aqsha_logo.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/device_authenticator.dart';
import 'unlock_glyph.dart';
import 'unlock_kind_icon.dart';

/// Экран блокировки (E1): знак, «Aqsha», «Данные под защитой», значок
/// проверки и кнопка «Открыть с Face ID» (на Android — «Разблокировать»).
/// Перекрывает всё приложение, поэтому без `Scaffold` и навигатора.
class LockScreen extends StatelessWidget {
  const LockScreen({
    super.key,
    required this.kind,
    required this.authenticating,
    required this.onUnlock,
  });

  final DeviceUnlockKind kind;
  final bool authenticating;
  final VoidCallback onUnlock;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final TextStyle? muted = text.bodySmall?.copyWith(color: skin.muted);
    return Material(
      color: skin.bg,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topCenter,
            radius: 1.2,
            colors: <Color>[
              skin.accent.withValues(alpha: 0.16),
              skin.accent.withValues(alpha: 0),
            ],
            stops: const <double>[0, 0.7],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
            child: Column(
              children: <Widget>[
                const AqshaLogo(),
                const SizedBox(height: 14),
                Text(
                  'Aqsha',
                  style: skin.heading(
                    text.headlineSmall!.copyWith(
                      color: skin.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Text(l.lockSubtitle, style: muted),
                const Spacer(),
                UnlockGlyph(kind: kind, active: authenticating),
                const SizedBox(height: 10),
                Text(
                  authenticating ? _checking(l) : '',
                  style: muted?.copyWith(fontWeight: FontWeight.w600),
                ),
                const Spacer(flex: 2),
                _Bottom(kind: kind, onUnlock: authenticating ? null : onUnlock),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _checking(AppLocalizations l) =>
      kind == DeviceUnlockKind.faceId ? l.lockLookAtScreen : l.lockConfirm;
}

/// Кнопка и подпись про код телефона.
class _Bottom extends StatelessWidget {
  const _Bottom({required this.kind, required this.onUnlock});

  final DeviceUnlockKind kind;
  final VoidCallback? onUnlock;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        FilledButton.icon(
          onPressed: onUnlock,
          style: FilledButton.styleFrom(minimumSize: const Size(0, 52)),
          icon: UnlockKindIcon(kind: kind, size: 20),
          label: Text(switch (kind) {
            DeviceUnlockKind.faceId => l.lockOpenFaceId,
            DeviceUnlockKind.touchId => l.lockOpenTouchId,
            DeviceUnlockKind.other => l.lockOpen,
          }),
        ),
        const SizedBox(height: 12),
        Text(
          '${l.lockFootPasscode}\n${l.lockFootWhen}',
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.labelSmall?.copyWith(color: skin.muted, height: 1.4),
        ),
      ],
    );
  }
}
