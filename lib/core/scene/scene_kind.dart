import '../theme/app_skin.dart';

/// Что идёт фоном на главной.
enum SceneKind {
  /// Ничего — только разовые выбросы (конфетти, крошки снега).
  none(0),

  /// Снег падает с покачиванием («Жаңа жыл»).
  snow(60),

  /// Золотые искры поднимаются и мерцают («Тәуелсіздік»).
  sparks(24);

  const SceneKind(this.count);

  /// Сколько частиц держит сцена; потолок — [maxCount].
  final int count;

  static const int maxCount = 120;

  /// Сцена стиля [skin].
  static SceneKind of(AppSkin skin) => switch (skin) {
    AppSkin.janaJyl => snow,
    AppSkin.tauelsizdik => sparks,
    _ => none,
  };
}
