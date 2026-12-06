import 'dart:ui' show Offset;

import 'particle_field.dart';

/// Куда [SceneController] отправляет выбросы — слой сцены.
abstract interface class SceneBurstTarget {
  /// Добавить частицы через [add] (второй аргумент — число цветов
  /// конфетти) и запустить тикер.
  void burst(void Function(ParticleField field, int colors) add);
}

/// Разовые выбросы в слое сцены: конфетти и крошки снега. Пока слой не
/// подключён (эффекты выключены) — ничего не делает.
class SceneController {
  SceneBurstTarget? _target;

  /// Подключает слой; вызывает сам слой сцены.
  void attach(SceneBurstTarget target) => _target = target;

  void detach(SceneBurstTarget target) {
    if (_target == target) _target = null;
  }

  /// Конфетти из точки [origin] в координатах слоя.
  void confetti(Offset origin) => _target?.burst(
    (ParticleField f, int colors) => f.burstConfetti(origin, colors: colors),
  );

  /// Крошки снега из [points] в координатах слоя.
  void crumbs(List<Offset> points) =>
      _target?.burst((ParticleField f, int _) => f.burstCrumbs(points));
}
