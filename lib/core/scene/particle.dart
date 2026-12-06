import 'dart:ui' show Offset;

/// Частица сцены: снежинка, искра, кусочек конфетти или крошка снега.
/// Изменяемая — поле частиц двигает её каждый кадр без лишних объектов.
class Particle {
  Particle({
    required this.position,
    required this.velocity,
    required this.size,
    required this.phase,
    this.gravity = 0,
    this.life = double.infinity,
    this.spin = 0,
    this.colorIndex = 0,
    this.round = true,
  });

  Offset position;
  Offset velocity;

  /// Радиус (круг) или сторона (прямоугольник конфетти), логические px.
  final double size;

  /// Сдвиг фазы покачивания и мерцания, радианы.
  final double phase;

  /// Ускорение вниз, px/с².
  final double gravity;

  /// Сколько живёт, с; у фона — бесконечно.
  final double life;
  double age = 0;

  /// Поворот конфетти, рад/с.
  final double spin;
  double angle = 0;

  /// Индекс цвета в палитре выброса.
  final int colorIndex;

  /// Круг (снег, искры, крошки) или прямоугольник (конфетти).
  final bool round;

  bool get isDead => age >= life;

  /// Прозрачность к концу жизни: 1 → 0; у фона — 1.
  double get fade => life.isFinite ? (1 - age / life).clamp(0.0, 1.0) : 1;
}
