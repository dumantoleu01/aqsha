/// Виджеты на рабочем столе: записать снимок и перерисовать (в приложении
/// — `home_widget`, в тестах — фейк).
abstract interface class HomeWidgetGateway {
  /// Снимок [snapshotJson] → виджеты; где виджетов нет — ничего.
  Future<void> publish(String snapshotJson);
}
