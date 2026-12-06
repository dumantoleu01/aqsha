import 'dart:math';
import 'dart:ui';

import 'package:aqsha/core/scene/particle.dart';
import 'package:aqsha/core/scene/particle_field.dart';
import 'package:aqsha/core/scene/scene_kind.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const Size screen = Size(390, 700);

  ParticleField field(SceneKind kind, {int seed = 7}) =>
      ParticleField(kind: kind, size: screen, random: Random(seed));

  bool inside(Particle p) =>
      p.position.dx >= -8 &&
      p.position.dx <= screen.width + 8 &&
      p.position.dy >= -8 &&
      p.position.dy <= screen.height + 8;

  test('сцена стиля: снег у «Жаңа жыл», искры у «Тәуелсіздік»', () {
    expect(SceneKind.of(AppSkin.janaJyl), SceneKind.snow);
    expect(SceneKind.of(AppSkin.tauelsizdik), SceneKind.sparks);
    for (final AppSkin skin in <AppSkin>[
      AppSkin.tun,
      AppSkin.qara,
      AppSkin.classic,
    ]) {
      expect(SceneKind.of(skin), SceneKind.none);
    }
  });

  test('снег: 60 снежинок по всему экрану, искр — 24, без сцены — ни одной', () {
    expect(field(SceneKind.snow).ambient, hasLength(60));
    expect(field(SceneKind.sparks).ambient, hasLength(24));
    expect(field(SceneKind.none).ambient, isEmpty);
    expect(field(SceneKind.snow).ambient.every(inside), isTrue);
  });

  test('одно и то же зерно — одна и та же картина', () {
    final List<Offset> a = <Offset>[
      for (final Particle p in field(SceneKind.snow, seed: 3).ambient)
        p.position,
    ];
    final List<Offset> b = <Offset>[
      for (final Particle p in field(SceneKind.snow, seed: 3).ambient)
        p.position,
    ];
    expect(a, b);
  });

  test('снег падает вниз, искры поднимаются', () {
    final ParticleField snow = field(SceneKind.snow);
    final ParticleField sparks = field(SceneKind.sparks);
    final Particle flake = snow.ambient.first;
    final Particle spark = sparks.ambient.first;
    flake.position = const Offset(100, 100);
    spark.position = const Offset(100, 600);

    snow.step(0.5);
    sparks.step(0.5);

    expect(flake.position.dy, greaterThan(100));
    expect(spark.position.dy, lessThan(600));
  });

  test('за минуту частицы не уходят за экран и не теряются', () {
    for (final SceneKind kind in <SceneKind>[SceneKind.snow, SceneKind.sparks]) {
      final ParticleField f = field(kind);
      for (int i = 0; i < 60 * 30; i++) {
        f.step(1 / 30);
      }
      expect(f.ambient, hasLength(kind.count), reason: kind.name);
      expect(f.ambient.every(inside), isTrue, reason: kind.name);
    }
  });

  test('огромный шаг (приложение вернулось из фона) режется до 50 мс', () {
    final ParticleField f = field(SceneKind.snow);
    final Particle flake = f.ambient.first..position = const Offset(100, 100);
    f.step(10);
    expect(flake.position.dy - 100, lessThan(60 * 0.05 + 1));
  });

  test('конфетти: разлетается из точки, падает и исчезает за 1,2 с', () {
    final ParticleField f = field(SceneKind.none);
    f.burstConfetti(const Offset(195, 300), count: 40, colors: 4);
    expect(f.bursts, hasLength(40));
    expect(f.isIdle, isFalse);
    expect(
      f.bursts.map((Particle p) => p.colorIndex).toSet(),
      <int>{0, 1, 2, 3},
    );

    f.step(0.05);
    expect(
      f.bursts.where((Particle p) => p.position != const Offset(195, 300)),
      hasLength(40),
    );
    for (int i = 0; i < 30; i++) {
      f.step(0.05);
    }
    expect(f.bursts, isEmpty);
    expect(f.isIdle, isTrue);
  });

  test('крошки снега падают из заданных точек', () {
    final ParticleField f = field(SceneKind.none);
    f.burstCrumbs(<Offset>[const Offset(10, 50), const Offset(30, 50)]);
    expect(f.bursts, hasLength(2));
    f.step(0.2);
    expect(f.bursts.every((Particle p) => p.position.dy > 50), isTrue);
  });

  test('новый размер: частицы остаются в пределах экрана', () {
    final ParticleField f = field(SceneKind.snow);
    f.resize(const Size(200, 300));
    expect(
      f.ambient.every(
        (Particle p) => p.position.dx <= 208 && p.position.dy <= 308,
      ),
      isTrue,
    );
  });
}
