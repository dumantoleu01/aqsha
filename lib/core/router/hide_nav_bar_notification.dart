import 'package:flutter/widgets.dart';

/// Экран просит спрятать (или вернуть) нижнюю панель приложения — на время
/// режима выбора, когда внизу своя панель действий. Ловит [AppShell].
class HideNavBarNotification extends Notification {
  const HideNavBarNotification({required this.hidden});

  final bool hidden;
}
