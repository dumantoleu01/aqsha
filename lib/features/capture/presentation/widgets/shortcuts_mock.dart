import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../l10n/app_localizations.dart';
import 'shortcuts_mock_parts.dart';

/// Мини-копия экрана «Новая автоматизация» в «Командах»: «палец» по кругу
/// показывает, что нажать «Кошелёк».
class ShortcutsMock extends StatefulWidget {
  const ShortcutsMock({super.key});

  /// Цикл подсказки (как в макете).
  static const Duration cycle = Duration(milliseconds: 3200);

  @override
  State<ShortcutsMock> createState() => _ShortcutsMockState();
}

class _ShortcutsMockState extends State<ShortcutsMock>
    with SingleTickerProviderStateMixin {
  late final AnimationController _loop = AnimationController(
    vsync: this,
    duration: ShortcutsMock.cycle,
  );

  /// Поза «нажатия» — для режима без анимаций.
  static const double _pressedAt = 0.6;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (AppMotion.reduced(context)) {
      _loop
        ..stop()
        ..value = _pressedAt;
    } else if (!_loop.isAnimating) {
      _loop.repeat();
    }
  }

  @override
  void dispose() {
    _loop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 12, 10, 10),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(6, 0, 6, 8),
            child: Text(
              l.wzMockNewAutomation,
              style: Theme.of(
                context,
              ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          MockRowList(rows: _rows(l, scheme), highlighted: 1, loop: _loop),
        ],
      ),
    );
  }

  /// Пункты «Новой автоматизации»; «палец» показывает на «Кошелёк».
  List<MockRowData> _rows(AppLocalizations l, ColorScheme scheme) =>
      <MockRowData>[
        (
          label: l.wzMockMessage,
          icon: Icons.chat_bubble,
          bg: scheme.primary,
          fg: scheme.onPrimary,
          tag: null,
        ),
        (
          label: l.wzMockWallet,
          icon: Icons.account_balance_wallet,
          bg: scheme.inverseSurface,
          fg: scheme.onInverseSurface,
          tag: null,
        ),
        (
          label: l.wzMockNotification,
          icon: Icons.notifications,
          bg: scheme.error,
          fg: scheme.onError,
          tag: 'iOS 27',
        ),
      ];
}
