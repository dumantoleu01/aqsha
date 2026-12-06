import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../scene/scene_scope.dart';
import '../scene/snow_caps.dart';
import '../theme/app_motion.dart';
import 'live_amount_layout.dart';
import 'rolling_glyph.dart';

/// Сумма, у которой при смене прокручиваются изменившиеся знаки лесенкой.
/// С [snow] внутри снежной сцены на верхушках цифр копится снег (полная
/// шапка — за 30 с сцены); тап по сумме или новая сумма его стряхивают.
/// Для чтения с экрана — одна строка [text].
class LiveAmount extends StatefulWidget {
  const LiveAmount(this.text, {super.key, required this.style, this.snow = false});

  final String text;
  final TextStyle style;
  final bool snow;

  @override
  State<LiveAmount> createState() => _LiveAmountState();
}

class _LiveAmountState extends State<LiveAmount> {
  /// Время сцены, когда снег стряхнули в последний раз.
  double? _shedAt;
  AmountLayout? _layout;
  SceneScope? _scene;

  @override
  void didUpdateWidget(LiveAmount old) {
    super.didUpdateWidget(old);
    if (old.text != widget.text) _shed();
  }

  @override
  Widget build(BuildContext context) {
    final TextScaler scaler = MediaQuery.textScalerOf(context);
    final AmountLayout layout = AmountLayout.of(
      widget.text,
      widget.style,
      scaler,
    );
    _layout = layout;
    _scene = widget.snow ? SceneScope.maybeOf(context) : null;
    Widget row = Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (int i = 0; i < layout.glyphs.length; i++)
          RollingGlyph(
            // Знаки выравниваются справа: «999 ₸» → «1 000 ₸».
            key: ValueKey<int>(layout.glyphs.length - i),
            char: layout.glyphs[i].char,
            style: widget.style,
            delay: AppMotion.stagger * i,
          ),
      ],
    );
    final SceneScope? scene = _scene;
    if (scene != null) row = _withSnow(scene, layout, scaler, row);
    return Semantics(
      label: widget.text,
      hint: scene == null ? null : AppLocalizations.of(context).snowShakeHint,
      excludeSemantics: true,
      child: row,
    );
  }

  Widget _withSnow(
    SceneScope scene,
    AmountLayout layout,
    TextScaler scaler,
    Widget row,
  ) {
    _shedAt ??= scene.handle.time;
    return GestureDetector(
      onTap: _shed,
      child: CustomPaint(
        foregroundPainter: SnowCapsPainter(
          tops: layout.digitTops,
          thickness: _thickness,
          repaint: scene.handle.frame,
        ),
        child: row,
      ),
    );
  }

  double _thickness() {
    final SceneScope? scene = _scene;
    if (scene == null) return 0;
    final double size = MediaQuery.textScalerOf(
      context,
    ).scale(widget.style.fontSize ?? 14);
    final double level = scene.still
        ? 1
        : snowCapLevel(scene.handle.time - (_shedAt ?? scene.handle.time));
    return snowCapThickness(fontSize: size, level: level);
  }

  /// Снег с цифр осыпается крошками и начинает копиться заново.
  void _shed() {
    final SceneScope? scene = _scene;
    final AmountLayout? layout = _layout;
    if (scene == null || layout == null || scene.still) return;
    final double h = _thickness();
    final RenderBox? box = context.findRenderObject() as RenderBox?;
    if (h > 0.5 && box != null && box.hasSize) {
      scene.handle.crumbsAt(<Offset>[
        for (final DigitTop d in layout.digitTops)
          for (int k = 0; k < 4; k++)
            box.localToGlobal(
              Offset(d.left + (d.right - d.left) * (k + 0.5) / 4, d.top - h),
            ),
      ]);
    }
    _shedAt = scene.handle.time;
  }
}
