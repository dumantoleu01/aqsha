import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../theme/skin_context.dart';
import '../theme/skin_tokens.dart';

/// Нижняя панель приложения: Главная · Операции · (место под «+») ·
/// Отчёты · Настройки. Индексы — ветки `StatefulShellRoute`. Саму «+»
/// ставит `Scaffold` (см. `AddEntryButton`).
class AppNavBar extends StatelessWidget {
  const AppNavBar({super.key, required this.currentIndex, required this.onTap});

  final int currentIndex;
  final ValueChanged<int> onTap;

  /// Высота без выреза снизу.
  static const double height = 58;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    Widget item(int index, IconData icon, IconData active, String label) =>
        Expanded(
          child: _NavItem(
            icon: currentIndex == index ? active : icon,
            label: label,
            selected: currentIndex == index,
            onTap: () => onTap(index),
          ),
        );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: skin.surface,
        border: Border(top: BorderSide(color: skin.line)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: height,
          child: Row(
            children: <Widget>[
              item(0, Icons.home_outlined, Icons.home_rounded, l.navDashboard),
              item(
                1,
                Icons.format_list_bulleted_rounded,
                Icons.format_list_bulleted_rounded,
                l.navTransactions,
              ),
              const Spacer(),
              item(
                2,
                Icons.bar_chart_outlined,
                Icons.bar_chart_rounded,
                l.navReports,
              ),
              item(3, Icons.tune_outlined, Icons.tune_rounded, l.navSettings),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final Color color = selected ? skin.accent : skin.muted;
    return Semantics(
      button: true,
      selected: selected,
      child: InkResponse(
        onTap: onTap,
        radius: 32,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(icon, size: 24, color: color),
            const SizedBox(height: 3),
            // Длинные подписи (kk «Операциялар») ужимаются, а не режутся.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: color,
                    fontSize: 11,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
