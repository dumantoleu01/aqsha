import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/calendar/calendar_month.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_skin.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/ornament_divider.dart';
import '../../../../l10n/app_localizations.dart';
import 'month_title.dart';

/// Шапка «Операций»: «Декабрь 2026 ▾» (тап — выбор месяца), поиск и
/// календарь месяца по счетам [accountIds] (пусто — все). У «Дала» под
/// шапкой — орнамент.
class MonthAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MonthAppBar({
    super.key,
    required this.month,
    required this.onPick,
    this.accountIds = const <int>{},
  });

  final CalendarMonth month;
  final VoidCallback onPick;
  final Set<int> accountIds;

  static const OrnamentDivider _ornament = OrnamentDivider();

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + _ornament.preferredSize.height);

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final bool dala = skin.skin == AppSkin.dala;
    // Кнопки на плашке поверхности, как в макете.
    final ButtonStyle chip = IconButton.styleFrom(
      backgroundColor: skin.surface,
      foregroundColor: skin.ink,
      elevation: skin.cardElevation,
      shadowColor: skin.shadow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(skin.controlRadius - 2),
      ),
    );
    return AppBar(
      titleSpacing: 12,
      title: MonthTitle(month: month, onTap: onPick),
      bottom: dala ? _ornament : null,
      actions: <Widget>[
        IconButton(
          style: chip,
          tooltip: l.txSearch,
          icon: const Icon(Icons.search_rounded),
          onPressed: () => context.push(AppRoutes.search),
        ),
        const SizedBox(width: 6),
        IconButton(
          style: chip,
          tooltip: l.txCalendar,
          icon: const Icon(Icons.calendar_month_outlined),
          onPressed: () =>
              context.push(AppRoutes.calendar(month, accounts: accountIds)),
        ),
        const SizedBox(width: 12),
      ],
    );
  }
}
