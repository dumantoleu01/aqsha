import 'dart:math' as math;
import 'dart:ui' show Offset, Size;

import 'particle.dart';
import 'scene_kind.dart';

/// Физика сцены без виджетов: фон ([ambient]) — снег падает с
/// покачиванием, искры поднимаются; выбросы ([bursts]) — конфетти и
/// крошки снега летят по параболе и гаснут. Уходящие за край частицы фона
/// возвращаются с другой стороны, поэтому их всегда [SceneKind.count].
class ParticleField {
  ParticleField({required this.kind, required Size size, math.Random? random})
    : _size = size,
      _random = random ?? math.Random() {
    for (int i = 0; i < kind.count; i++) {
      ambient.add(_spawn());
    }
  }

  final SceneKind kind;
  final math.Random _random;
  Size _size;

  final List<Particle> ambient = <Particle>[];
  final List<Particle> bursts = <Particle>[];

  /// Время сцены, с — для покачивания и мерцания.
  double time = 0;

  /// Самый длинный шаг: после паузы частицы не прыгают через экран.
  static const double maxStep = 0.05;

  /// Запас за краем, где частица ещё не перенесена.
  static const double _margin = 6;

  Size get size => _size;

  /// Нечего двигать: фона нет и выбросы догорели.
  bool get isIdle => ambient.isEmpty && bursts.isEmpty;

  /// Новый размер экрана: частицы фона переносятся внутрь.
  void resize(Size size) {
    if (size == _size) return;
    _size = size;
    for (final Particle p in ambient) {
      p.position = Offset(
        p.position.dx % (size.width + 1),
        p.position.dy % (size.height + 1),
      );
    }
  }

  /// Шаг на [seconds] (не больше [maxStep]).
  void step(double seconds) {
    final double dt = math.min(seconds, maxStep);
    time += dt;
    for (final Particle p in ambient) {
      _moveAmbient(p, dt);
    }
    for (final Particle p in bursts) {
      p
        ..velocity = p.velocity.translate(0, p.gravity * dt)
        ..position = p.position + p.velocity * dt
        ..angle += p.spin * dt
        ..age += dt;
    }
    bursts.removeWhere((Particle p) => p.isDead);
  }

  /// Конфетти из [origin]: [count] кусочков [colors] цветов разлетаются
  /// вверх и в стороны и за 1,2 с падают и гаснут.
  void burstConfetti(Offset origin, {int count = 46, int colors = 4}) {
    for (int i = 0; i < count; i++) {
      final double angle = _random.nextDouble() * 2 * math.pi;
      final double speed = 80 + _random.nextDouble() * 190;
      bursts.add(
        Particle(
          position: origin,
          velocity: Offset(
            math.cos(angle) * speed,
            math.sin(angle) * speed - 120,
          ),
          size: 4 + _random.nextDouble() * 4,
          phase: 0,
          gravity: 420,
          life: 1.2,
          spin: 8 * (_random.nextBool() ? 1 : -1),
          colorIndex: i % colors,
          round: false,
        ),
      );
    }
  }

  /// Крошки снега из [points] (снег с верхней кромки цифр) падают за 0,6 с.
  void burstCrumbs(List<Offset> points) {
    for (final Offset point in points) {
      bursts.add(
        Particle(
          position: point,
          velocity: Offset(
            (_random.nextDouble() - 0.5) * 40,
            20 + _random.nextDouble() * 60,
          ),
          size: 1 + _random.nextDouble() * 1.3,
          phase: 0,
          gravity: 300,
          life: 0.6,
        ),
      );
    }
  }

  void _moveAmbient(Particle p, double dt) {
    final double sway = math.sin(time * 1.1 + p.phase) * _swayOf(kind);
    final double w = _size.width;
    final double h = _size.height;
    Offset next = p.position + Offset(sway * dt, p.velocity.dy * dt);
    if (next.dy > h + _margin) next = Offset(_random.nextDouble() * w, -4);
    if (next.dy < -_margin) next = Offset(_random.nextDouble() * w, h + 4);
    if (next.dx < -_margin) next = Offset(w + 4, next.dy);
    if (next.dx > w + _margin) next = Offset(-4, next.dy);
    p.position = next;
  }

  /// Новая частица фона в случайном месте экрана.
  Particle _spawn() {
    final bool snow = kind == SceneKind.snow;
    final double x = _random.nextDouble() * _size.width;
    final double y = _random.nextDouble() * _size.height;
    final double speed = snow
        ? 18 + _random.nextDouble() * 34
        : -(6 + _random.nextDouble() * 10);
    return Particle(
      position: Offset(x, y),
      velocity: Offset(0, speed),
      size: snow
          ? 1 + _random.nextDouble() * 2.2
          : 1 + _random.nextDouble() * 1.6,
      phase: _random.nextDouble() * 2 * math.pi,
    );
  }

  static double _swayOf(SceneKind kind) =>
      kind == SceneKind.snow ? 10 : 6;
}
