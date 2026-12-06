import 'package:flutter/widgets.dart';

/// Сцена, видимая изнутри [SceneScope]: её время, кадры и крошки снега.
abstract interface class SceneHandle {
  /// Время сцены, с; стоит, пока стоит тикер (приложение в фоне).
  double get time;

  /// Кадры сцены — перерисовка без своего тикера.
  Listenable get frame;

  /// Крошки снега из точек [globalPoints] (глобальные координаты).
  void crumbsAt(List<Offset> globalPoints);
}

/// Даёт виджетам внутри включённой сцены доступ к ней: так снег на цифрах
/// суммы растёт вместе со сценой и осыпается её же частицами. Есть только
/// при включённых «Живых эффектах».
class SceneScope extends InheritedWidget {
  const SceneScope({
    super.key,
    required this.handle,
    required this.enabled,
    required this.still,
    required super.child,
  });

  final SceneHandle handle;

  /// «Живые эффекты» включены; иначе [maybeOf] отвечает `null`.
  final bool enabled;

  /// Сцена неподвижна («Уменьшить движение», «фотоаппарат»): снег лежит
  /// полной шапкой и не осыпается.
  final bool still;

  /// Включённая сцена над [context]; нет её или эффекты выключены — `null`.
  static SceneScope? maybeOf(BuildContext context) {
    final SceneScope? scope = context
        .dependOnInheritedWidgetOfExactType<SceneScope>();
    return scope != null && scope.enabled ? scope : null;
  }

  @override
  bool updateShouldNotify(SceneScope old) =>
      old.handle != handle || old.enabled != enabled || old.still != still;
}
