import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../theme/app_motion.dart';
import '../theme/skin_context.dart';
import 'live_effects_cubit.dart';
import 'scene_controller.dart';
import 'particle_field.dart';
import 'scene_kind.dart';
import 'scene_painter.dart';
import 'scene_scope.dart';

export 'scene_controller.dart';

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
    with SingleTickerProviderStateMixin
    implements SceneHandle, SceneBurstTarget {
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
    widget.controller?.attach(this);
    final AppLifecycleState? now = WidgetsBinding.instance.lifecycleState;
    _foreground = now == null || now == AppLifecycleState.resumed;
    _lifecycle = AppLifecycleListener(onStateChange: _onLifecycle);
  }

  @override
  void didUpdateWidget(SceneLayer old) {
    super.didUpdateWidget(old);
    if (old.controller != widget.controller) {
      old.controller?.detach(this);
      widget.controller?.attach(this);
    }
    if (old.kind != widget.kind) _field = null;
  }

  @override
  void dispose() {
    widget.controller?.detach(this);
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
            child: SceneScope(
              handle: this,
              enabled: _enabled,
              still: _still,
              child: widget.child,
            ),
          ),
        );
      },
    );
  }

  @override
  double get time => _field?.time ?? 0;

  @override
  Listenable get frame => _frame;

  @override
  void crumbsAt(List<Offset> globalPoints) {
    final RenderBox? box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    burst(
      (ParticleField f, int _) => f.burstCrumbs(<Offset>[
        for (final Offset p in globalPoints) box.globalToLocal(p),
      ]),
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

  @override
  void burst(void Function(ParticleField field, int colors) add) {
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
      _enabled && !_still && _foreground && !(_field?.isIdle ?? true);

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
