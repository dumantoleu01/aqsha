/// Сборка для тестировщика: собрана с `--dart-define=TESTER_BUILD=true`.
/// В обычной (продовой) сборке страницы «Что нового — для теста» нет.
const bool kTesterBuild = bool.fromEnvironment('TESTER_BUILD');

/// Что нового в одной сборке — короткие пункты, что проверить.
class TesterRelease {
  const TesterRelease({required this.title, required this.items});

  /// Например «10.12 — вечер».
  final String title;
  final List<String> items;
}
