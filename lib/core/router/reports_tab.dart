/// Сегменты вкладки «Отчёты». Имя — в адресе (`/reports?tab=budgets`).
enum ReportsTab {
  charts,
  stats,
  budgets;

  /// Сегмент по имени из адреса; незнакомое или `null` — «Графики».
  static ReportsTab fromName(String? name) {
    for (final ReportsTab tab in values) {
      if (tab.name == name) return tab;
    }
    return charts;
  }
}
