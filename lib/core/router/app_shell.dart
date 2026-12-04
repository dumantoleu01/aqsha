import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'add_entry_button.dart';
import 'app_nav_bar.dart';
import 'app_routes.dart';
import 'hide_nav_bar_notification.dart';

/// Каркас с нижней панелью (Главная · Операции · «+» · Отчёты ·
/// Настройки). Сохраняет состояние каждой вкладки (IndexedStack) через
/// StatefulShellRoute. Экран может спрятать панель
/// ([HideNavBarNotification]) — например, в режиме выбора; при смене
/// вкладки панель возвращается.
class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  /// Чисто локальное состояние вида: спрятана ли панель.
  bool _navHidden = false;

  @override
  void didUpdateWidget(AppShell old) {
    super.didUpdateWidget(old);
    if (old.navigationShell.currentIndex !=
        widget.navigationShell.currentIndex) {
      _navHidden = false;
    }
  }

  void _onTap(int index) {
    final StatefulNavigationShell shell = widget.navigationShell;
    shell.goBranch(index, initialLocation: index == shell.currentIndex);
  }

  bool _onHide(HideNavBarNotification n) {
    if (n.hidden != _navHidden) setState(() => _navHidden = n.hidden);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    // Клавиатура открыта — «+» не висит над ней.
    final bool keyboard = MediaQuery.viewInsetsOf(context).bottom > 0;
    return NotificationListener<HideNavBarNotification>(
      onNotification: _onHide,
      child: Scaffold(
        body: widget.navigationShell,
        bottomNavigationBar: _navHidden
            ? null
            : AppNavBar(
                currentIndex: widget.navigationShell.currentIndex,
                onTap: _onTap,
              ),
        floatingActionButton: _navHidden || keyboard
            ? null
            : AddEntryButton(onPressed: () => context.push(AppRoutes.newEntry)),
        floatingActionButtonLocation: const AddEntryButtonLocation(),
      ),
    );
  }
}
