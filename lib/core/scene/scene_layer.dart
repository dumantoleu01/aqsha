import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../theme/app_motion.dart';
import '../theme/skin_context.dart';
import 'live_effects_cubit.dart';
import 'particle_field.dart';
import 'scene_kind.dart';
import 'scene_painter.dart';

/// Разовые выбросы в [SceneLayer]: конфетти и крошки снега. Пока слой не
/// подключён (эффекты выключены) — ничего не делает.
class SceneController {
  _SceneLayerState? _layer;

  /// Конфетти из точки [origin] в координатах слоя.
  void confetti(Offset origin) => _layer?._burst(
    (ParticleField f, int colors) => f.burstConfetti(origin, colors: colors),
  );

  /// Крошки снега из [points] в координатах слоя.
  void crumbs(List<Offset> points) =>
      _layer?._burst((ParticleField f, int _) => f.burstCrumbs(points));
}

/// Сцена поверх [child]: снег, искры, конфетти. Частицы не ловят касания и
/// обрезаются по краям слоя. Идёт, пока экран виден и приложение на
/// переднем плане; при «Уменьшить движение» — один неподвижный кадр; при
/// выключенных «Живых эффектах» — только [child].
class SceneLayer extends StatefulWidget {
  const SceneLayer({
    super.key,
    required this.kind,
    required this.child,
    this.controller,
    this.confettiColors = const <Color>[],
    this.random,
  });

  final SceneKind kind;
  final Widget child;
  final SceneController? controller;
  final List<Color> confettiColors;

  /// Случайность частиц; в тестах — с зерном.
  final math.Random? random;

  /// «Фотоаппарат»: сцена рисует неподвижный кадр, тикер не идёт.
  @visibleForTesting
  static bool frozenForTests = false;

  @override
  State<SceneLayer> createState() => _SceneLayerState();
}

class _SceneLayerState extends State<SceneLayer>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker = createTicker(_tick);
  late final AppLifecycleListener _lifecycle;
  final ValueNotifier<int> _frame = ValueNotifier<int>(0);
  ParticleField? _field;
  Duration _last = Duration.zero;
  bool _enabled = false;
  bool _still = false;
  bool _foreground = true;
  bool _syncQueued = false;

  @override
  void initState() {
    super.initState();
    widget.controller?._layer = this;
    final AppLifecycleState? now = WidgetsBinding.instance.lifecycleState;
    _foreground = now == null || now == AppLifecycleState.resumed;
    _lifecycle = AppLifecycleListener(onStateChange: _onLifecycle);
  }

  @override
  void didUpdateWidget(SceneLayer old) {
    super.didUpdateWidget(old);
    if (old.controller != widget.controller) {
      if (old.controller?._layer == this) old.controller?._layer = null;
      widget.controller?._layer = this;
    }
    if (old.kind != widget.kind) _field = null;
  }

  @override
  void dispose() {
    if (widget.controller?._layer == this) widget.controller?._layer = null;
    _ticker.dispose();
    _lifecycle.dispose();
    _frame.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _enabled = liveEffectsOf(context);
    _still = AppMotion.reduced(context) || SceneLayer.frozenForTests;
    final Color spark = context.skin.ornament;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final ParticleField field = _fieldFor(constraints.biggest);
        _queueSync();
        return ClipRect(
          child: CustomPaint(
            foregroundPainter: _enabled
                ? ScenePainter(
                    field: field,
                    sparkColor: spark,
                    confettiColors: widget.confettiColors,
                    repaint: _frame,
                  )
                : null,
            child: widget.child,
          ),
        );
      },
    );
  }

  ParticleField _fieldFor(Size size) {
    final ParticleField? field = _field;
    if (field != null && field.kind == widget.kind) {
      return field..resize(size);
    }
    return _field = ParticleField(
      kind: widget.kind,
      size: size,
      random: widget.random,
    );
  }

  void _burst(void Function(ParticleField field, int colors) add) {
    final ParticleField? field = _field;
    if (field == null || !_enabled || _still) return;
    add(field, math.max(1, widget.confettiColors.length));
    _sync();
  }

  void _onLifecycle(AppLifecycleState state) {
    _foreground = state == AppLifecycleState.resumed;
    _sync();
  }

  bool get _wantsTicker =>
      _enabled &&
      !_still &&
      _foreground &&
      !(_field?.isIdle ?? true);

  /// Тикер запускается и останавливается после кадра, не во время сборки.
  void _queueSync() {
    if (_syncQueued) return;
    _syncQueued = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _syncQueued = false;
      _sync();
    });
  }

  void _sync() {
    if (!mounted) return;
    if (_wantsTicker && !_ticker.isActive) {
      _last = Duration.zero;
      _ticker.start();
    } else if (!_wantsTicker && _ticker.isActive) {
      _ticker.stop();
    }
  }

  void _tick(Duration elapsed) {
    final ParticleField? field = _field;
    if (field == null) return;
    final double dt = _last == Duration.zero
        ? 0
        : (elapsed - _last).inMicroseconds / Duration.microsecondsPerSecond;
    _last = elapsed;
    field.step(dt);
    _frame.value++;
    if (field.isIdle) _ticker.stop();
  }
}
